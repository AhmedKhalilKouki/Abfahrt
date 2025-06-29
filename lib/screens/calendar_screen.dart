import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'dart:collection';

// Import all the screens needed for navigation
import 'dashboard_screen.dart';
import 'payment_screen.dart';
//import 'theory_screen.dart';
//import 'progress_screen.dart';
import 'settings_screen.dart';

/// Data model for an appointment, now including a time.
class Appointment {
  String title;
  String type;
  String comment;
  TimeOfDay time; // Field to store the appointment time

  Appointment({
    required this.title,
    required this.type,
    this.comment = '',
    required this.time, // Make time required
  });

  @override
  String toString() => title;
}

/// A utility function to hash DateTime objects for use in maps.
int getHashCode(DateTime key) {
  return key.day * 1000000 + key.month * 10000 + key.year;
}

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({Key? key}) : super(key: key);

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
      )..addAll({
        // Mock Data updated with TimeOfDay
        DateTime.now().add(const Duration(days: 1)): [
          Appointment(
            title: 'Driving Lesson',
            type: 'Driving Lesson',
            comment: 'Focus on parking.',
            time: const TimeOfDay(hour: 10, minute: 30),
          ),
          Appointment(
            title: 'Theory Class',
            type: 'Theory Lesson',
            time: const TimeOfDay(hour: 18, minute: 0),
          ),
        ],
        DateTime.now().add(const Duration(days: 10)): [
          Appointment(
            title: 'Driving Exam',
            type: 'Driving Exam',
            comment: 'At the main test center.',
            time: const TimeOfDay(hour: 8, minute: 45),
          ),
        ],
        DateTime.now().add(const Duration(days: -5)): [
          Appointment(
            title: 'Driving Lesson',
            type: 'Driving Lesson',
            time: const TimeOfDay(hour: 14, minute: 0),
          ),
        ],
      });

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _selectedAppointments = ValueNotifier(
      _getAppointmentsForDay(_selectedDay!),
    );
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

  void _showAppointmentDialog({Appointment? appointment}) {
    final TextEditingController titleController = TextEditingController(
      text: appointment?.title,
    );
    final TextEditingController commentController = TextEditingController(
      text: appointment?.comment,
    );
    String selectedType = appointment?.type ?? 'Driving Lesson';
    TimeOfDay selectedTime = appointment?.time ?? TimeOfDay.now();
    final List<String> appointmentTypes = [
      'Driving Lesson',
      'Theory Lesson',
      'Driving Exam',
      'Theoretical Exam',
    ];

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            appointment == null ? 'Book Appointment' : 'Edit Appointment',
          ),
          content: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DropdownButtonFormField<String>(
                      value: selectedType,
                      decoration: const InputDecoration(
                        labelText: 'Appointment Type',
                      ),
                      items: appointmentTypes
                          .map(
                            (type) => DropdownMenuItem(
                              value: type,
                              child: Text(type),
                            ),
                          )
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
                    Text("Time", style: Theme.of(context).textTheme.bodySmall),
                    // START: EDITED SECTION - Replaced Row with ListTile to fix overflow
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
                        if (picked != null && picked != selectedTime) {
                          setState(() {
                            selectedTime = picked;
                          });
                        }
                      },
                    ),
                    // END: EDITED SECTION
                    const SizedBox(height: 16),
                    TextField(
                      controller: commentController,
                      decoration: const InputDecoration(
                        labelText: 'Comment / Note',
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
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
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
                    if (_appointments[_selectedDay!] == null) {
                      _appointments[_selectedDay!] = [];
                    }
                    _appointments[_selectedDay!]!.add(newAppointment);
                  } else {
                    final dayAppointments = _appointments[_selectedDay!]!;
                    final index = dayAppointments.indexOf(appointment);
                    dayAppointments[index] = newAppointment;
                  }
                });

                _selectedAppointments.value = _getAppointmentsForDay(
                  _selectedDay!,
                );
                Navigator.of(context).pop();
              },
              child: const Text('Save'),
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
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Calendar & Bookings'),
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
        tooltip: 'Book Appointment',
      ),
      body: Column(
        children: [
          TableCalendar<Appointment>(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            calendarFormat: _calendarFormat,
            eventLoader: _getAppointmentsForDay,
            startingDayOfWeek: StartingDayOfWeek.monday,
            onDaySelected: _onDaySelected,
            onFormatChanged: (format) {
              if (_calendarFormat != format) {
                setState(() {
                  _calendarFormat = format;
                });
              }
            },
            onPageChanged: (focusedDay) {
              _focusedDay = focusedDay;
            },
            headerStyle: const HeaderStyle(
              titleCentered: true,
              formatButtonVisible: true,
            ),
            calendarStyle: CalendarStyle(
              markerDecoration: const BoxDecoration(
                color: Colors.redAccent,
                shape: BoxShape.circle,
              ),
              todayDecoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.5),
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
                    child: Text("No appointments for this day."),
                  );
                }
                return ListView.builder(
                  itemCount: value.length,
                  itemBuilder: (context, index) {
                    final appointment = value[index];
                    return Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 4.0,
                      ),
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
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => _showAppointmentDialog(
                                appointment: appointment,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: const Text("Confirm Deletion"),
                                    content: const Text(
                                      "Are you sure you want to delete this appointment?",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text("Cancel"),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          setState(() {
                                            _appointments[_selectedDay!]
                                                ?.remove(appointment);
                                            _selectedAppointments.value =
                                                _getAppointmentsForDay(
                                                  _selectedDay!,
                                                );
                                          });
                                          Navigator.pop(context);
                                        },
                                        child: const Text("Delete"),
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
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const DashboardScreen(),
                ),
              );
              break;
            case 1:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
              break;
            case 3:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const PaymentScreen()),
              );
              break;
            case 4:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const PaymentScreen()),
              );
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "Theory"),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: "Calendar",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.show_chart),
            label: "Progress",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.payment), label: "Payments"),
        ],
      ),
    );
  }
}
