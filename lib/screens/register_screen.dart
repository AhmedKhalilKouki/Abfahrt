import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Welcome to Abfahrt",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                "Ready to Register?\nCreate an account to access all features.",
              ),
              SizedBox(height: 24),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {},
                child: SizedBox(
                  width: double.infinity,
                  child: Center(child: Text("Register")),
                ),
              ),
              SizedBox(height: 16),
              Center(child: Text("Or")),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  OutlinedButton(
                    onPressed: () {},
                    child: Text("Apple Account"),
                  ),
                  OutlinedButton(
                    onPressed: () {},
                    child: Text("Google Account"),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context); // Back to login
                  },
                  child: Text("Already have an account? Log In"),
                ),
              ),
              Divider(height: 32),
              Text("Need Help?", style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("✅ I didn’t receive an email"),
                  Text("✅ My email is incorrect"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
