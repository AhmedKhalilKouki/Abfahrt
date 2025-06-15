import 'package:flutter/material.dart';

class PasswordForgottenScreen extends StatelessWidget {
  const PasswordForgottenScreen({super.key});

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Forgot Password"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Abfahrt",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const Text("Your journey to a new license begins here!"),
              const SizedBox(height: 20),
              const Row(
                children: [
                  const Icon(Icons.drive_eta, size: 40, color: Colors.blue),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Reset Your Password",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text("Please enter your email address"),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text("Email Address"),
              const TextField(
                decoration: const InputDecoration(
                  labelText: "Email Address",
                  hintText: "Enter your Email",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 5),
              const Text("We will send you a link to reset your Password"),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      child: const Text("Cancel"),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                      ),
                      child: const Text("Send Reset Link"),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              const Text(
                "Need Help? ",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const Text("Common Issues"),
              const SizedBox(height: 10),
              ListTile(
                leading: const Icon(Icons.help, color: Colors.red),
                title: const Text("I didn't receive an email"),
                subtitle: const Text("Check your spam folder"),
              ),
              ListTile(
                leading: const Icon(Icons.person, color: Colors.amber),
                title: const Text("My email is incorrect"),
                subtitle: const Text("Contact support"),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.vpn_key), label: "Login"),
          BottomNavigationBarItem(icon: Icon(Icons.phone), label: "Contact Us"),
        ],
      ),
    );
  }
}
