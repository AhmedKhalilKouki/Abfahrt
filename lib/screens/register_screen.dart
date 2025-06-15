import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                const Text(
                "Welcome to Abfahrt",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 16),
              const Text("Abfahrt",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const Text("Your journey to a new license begins hgere!"),

              const SizedBox(height: 24),
              Row(
                children: [
                  const Icon(
                      Icons.directions_car, size: 48, color: Colors.blue),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const[
                      Text(
                        "Ready to register?",
                        style: TextStyle(fontWeight: FontWeight.bold),

                      ),
                      Text("Join our community of learners!"),

                    ],
                  ),
                ],
              ),

              const SizedBox(height: 24),
              const Text("Email"),
              const SizedBox(height: 8),

              const TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Enter your email",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              const Text("This will be your login"),
              const SizedBox(height: 16),
              const Text("Password"),
              const SizedBox(height: 8),
              const TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Create a password",
                  border: OutlineInputBorder(),),
              ),
              const SizedBox(height: 8),
              const Text("Make it strong!"),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed:(){
            Navigator.pushReplacementNamed(context,'/dashboard');

            },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text("Register"),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.black),
              padding: const EdgeInsets.symmetric(vertical: 16),),
            child: const Text("Switch to login"),
          ),
        ),
        const SizedBox(height: 32),
        const Text(
          "Need Help?",
          style: TextStyle(fontWeight: FontWeight.bold),

        ),
        const Text("Common Issues"),
        const SizedBox(height: 16),
        ListTile(
          leading: const Icon(Icons.help_outline, color: Colors.red),
          title: const Text("I didn't recieve an email"),
          subtitle: const Text("check your spam folder"),
        ),
        ListTile(
            leading: const Icon(Icons.person_outline, color: Colors.amber),
        title: const Text("My email is incorrect"),
        subtitle: const Text("Contact support"),
    ),
    ],
    ),
    ),
    ),
    bottomNavigationBar: BottomNavigationBar(
    currentIndex: 0,
    items: const [
    BottomNavigationBarItem(
    icon: Icon(Icons.login),
    label: "Login",
    ),
    BottomNavigationBarItem(
    icon: Icon(Icons.contact_phone),
    label: "Contact Us",
    ),
    ],
    )
    );
  }
}
