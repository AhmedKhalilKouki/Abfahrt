import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'dart:collection';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

import 'dashboard_screen.dart';
import 'payment_screen.dart';
import 'quiz_screen.dart';
import 'progress_screen.dart';
import 'settings_screen.dart';
import 'fee_repository.dart';

class Appointment {
  String title;
  String type;
  String comment;
  TimeOfDay time;

  Appointment({
    required this.title,
    required this.type,
    this.comment = '',
    required this.time,
  });

  Map<String, dynamic> toJson() => {
    'title': title,
    'type': type,
    'comment': comment,
    'hour': time.hour,
    'minute': time.minute,
  };

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      title: json['title'],
      type: json['type'],
      comment: json['comment'],
      time: TimeOfDay(hour: json['hour'], minute: json['minute']),
    );
  }

  @override
  String toString() => title;
}

int getHashCode(DateTime key) =>
    key.day * 1000000 + key.month * 10000 + key.year;

class CalendarScreen extends StatefulWidget {
  final bool openDialogOnLoad;
  const CalendarScreen({Key? key, this.openDialogOnLoad = false})
      : super(key: key);

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late final ValueNotifier<List<Appointment>> _selectedAppointments;
  CalendarFormat _calendarFormat = CalendarFormat.week;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  late final LinkedHashMap<DateTime, List<Appointment>> _appointments =
  LinkedHashMap<DateTime, List<Appointment>>(
    equals: isSameDay,
    hashCode: getHashCode,
  )..addAll({});

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _selectedAppointments = ValueNotifier(
      _getAppointmentsForDay(_selectedDay!),
    );
    _loadAppointments();

    if (widget.openDialogOnLoad) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showAppointmentDialog();
      });
    }
  }

  @override
  void dispose() {
    _selectedAppointments.dispose();
    super.dispose();
  }

  List<Appointment> _getAppointmentsForDay(DateTime day) {
    final appointments = _appointments[day] ?? [];
    appointments.sort((a, b) {
      final aTime = a.time.hour * 60 + a.time.minute;
      final bTime = b.time.hour * 60 + b.time.minute;
      return aTime.compareTo(bTime);
    });
    return appointments;
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      setState(() {
        _selectedDay = selectedDay;
        _focusedDay = focusedDay;
      });
      _selectedAppointments.value = _getAppointmentsForDay(selectedDay);
    }
  }

  Future<void> _saveAppointments() async {
    final prefs = await SharedPreferences.getInstance();
    final Map<String, dynamic> data = {};

    _appointments.forEach((date, appointments) {
      data[date.toIso8601String()] =
          appointments.map((a) => a.toJson()).toList();
    });

    await prefs.setString('appointments', jsonEncode(data));
  }

  Future<void> _loadAppointments() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString('appointments');

    if (jsonString == null) return;

    final Map<String, dynamic> data = jsonDecode(jsonString);
    data.forEach((key, value) {
      final DateTime date = DateTime.parse(key);
      final List list = value as List;
      final List<Appointment> appointments =
      list.map((item) => Appointment.fromJson(item)).toList();
      _appointments[date] = appointments;
    });

    if (_selectedDay != null) {
      _selectedAppointments.value = _getAppointmentsForDay(_selectedDay!);
    }
  }

  void _showAppointmentDialog({Appointment? appointment}) {
    final TextEditingController titleController =
    TextEditingController(text: appointment?.title);
    final TextEditingController commentController =
    TextEditingController(text: appointment?.comment);
    String selectedType = appointment?.type ?? 'Fahrstunde';
    TimeOfDay selectedTime = appointment?.time ?? TimeOfDay.now();

    final List<String> appointmentTypes = [
      'Fahrstunde',
      'Sonderfahrt',
      'Simulatorstunde',
      'Theoriestunde',
      'Fahrprüfung',
      'Theorieprüfung',
    ];

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            appointment == null ? 'Termin buchen' : 'Termin bearbeiten',
          ),
          content: StatefulBuilder(
            builder: (context, setState) {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    DropdownButtonFormField<String>(
                      value: selectedType,
                      decoration: const InputDecoration(labelText: 'Terminart'),
                      items: appointmentTypes
                          .map((type) => DropdownMenuItem(
                        value: type,
                        child: Text(type),
                      ))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            selectedType = value;
                            titleController.text = value;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 24),
                    Text("Uhrzeit",
                        style: Theme.of(context).textTheme.bodySmall),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      title: Text(
                        selectedTime.format(context),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      trailing: const Icon(Icons.arrow_drop_down),
                      onTap: () async {
                        final TimeOfDay? picked = await showTimePicker(
                          context: context,
                          initialTime: selectedTime,
                        );
                        if (picked != null) {
                          setState(() {
                            selectedTime = picked;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: commentController,
                      decoration: const InputDecoration(
                        labelText: 'Kommentar / Notiz',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Abbrechen'),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isEmpty) return;

                final newAppointment = Appointment(
                  title: selectedType,
                  type: selectedType,
                  comment: commentController.text,
                  time: selectedTime,
                );

                setState(() {
                  if (appointment == null) {
                    _appointments
                        .putIfAbsent(_selectedDay!, () => [])
                        .add(newAppointment);
                    FeeRepository.addFee(
                      title:
                      '$selectedType - ${DateFormat('dd.MM.yyyy').format(_selectedDay!)}',
                      category: selectedType,
                      date: _selectedDay!,
                    );
                  } else {
                    final index = _appointments[_selectedDay!]!
                        .indexOf(appointment);
                    _appointments[_selectedDay!]![index] = newAppointment;
                  }
                });

                _selectedAppointments.value =
                    _getAppointmentsForDay(_selectedDay!);
                _saveAppointments(); // ✅ speichern
                Navigator.pop(context);
              },
              child: const Text('Speichern'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalender'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const DashboardScreen()),
                  (route) => false,
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAppointmentDialog,
        child: const Icon(Icons.add),
        tooltip: 'Termin buchen',
      ),
      body: Column(
        children: [
          TableCalendar<Appointment>(
            locale: 'de_DE',
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            calendarFormat: _calendarFormat,
            eventLoader: _getAppointmentsForDay,
            startingDayOfWeek: StartingDayOfWeek.monday,
            onDaySelected: _onDaySelected,
            onFormatChanged: (format) {
              setState(() {
                _calendarFormat = format;
              });
            },
            onPageChanged: (focusedDay) {
              _focusedDay = focusedDay;
            },
            headerStyle:
            const HeaderStyle(titleCentered: true, formatButtonVisible: true),
            calendarStyle: CalendarStyle(
              markerDecoration: const BoxDecoration(
                color: Colors.redAccent,
                shape: BoxShape.circle,
              ),
              todayDecoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
              selectedDecoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                shape: BoxShape.circle,
              ),
            ),
          ),
          const SizedBox(height: 8.0),
          Expanded(
            child: ValueListenableBuilder<List<Appointment>>(
              valueListenable: _selectedAppointments,
              builder: (context, value, _) {
                if (value.isEmpty) {
                  return const Center(
                    child: Text("Keine Termine für diesen Tag."),
                  );
                }
                return ListView.builder(
                  itemCount: value.length,
                  itemBuilder: (context, index) {
                    final appointment = value[index];
                    return Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12.0, vertical: 4.0),
                      decoration: BoxDecoration(
                        border: Border.all(),
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Theme.of(context).primaryColorLight,
                          child: Text(
                            appointment.time
                                .format(context)
                                .replaceAll(' ', '\n'),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(context).primaryColorDark,
                            ),
                          ),
                        ),
                        title: Text(appointment.title),
                        subtitle: appointment.comment.isNotEmpty
                            ? Text(appointment.comment)
                            : null,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(Icons.edit,
                                  color:
                                  Theme.of(context).colorScheme.primary),
                              onPressed: () => _showAppointmentDialog(
                                  appointment: appointment),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: const Text("Löschen bestätigen"),
                                    content: const Text(
                                      "Möchtest du diesen Termin wirklich löschen?",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(context),
                                        child: const Text("Abbrechen"),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          setState(() {
                                            _appointments[_selectedDay!]
                                                ?.remove(appointment);
                                            _selectedAppointments.value =
                                                _getAppointmentsForDay(
                                                    _selectedDay!);
                                          });
                                          _saveAppointments(); // ✅ speichern nach löschen
                                          Navigator.pop(context);
                                        },
                                        child: const Text("Löschen"),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 2,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 2) return;
          switch (index) {
            case 0:
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (_) => const DashboardScreen()));
              break;
            case 1:
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (_) => const QuizScreen()));
              break;
            case 3:
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (_) => ProgressScreen()));
              break;
            case 4:
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (_) => const PaymentScreen()));
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Startseite"),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "Theorie"),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today), label: "Kalender"),
          BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart), label: "Fortschritt"),
          BottomNavigationBarItem(
              icon: Icon(Icons.payment), label: "Zahlungen"),
        ],
      ),
    );
  }
}
