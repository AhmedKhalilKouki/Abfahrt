import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Welcome to Abfahrt",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text("Welcome back! Please login to your account."),
              const SizedBox(height: 24),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              const TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      // Implement forgot password logic here
                    },
                    child: const Text("Forgot Password?"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Implement login logic here
                    },
                    child: const Text("Log In"),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Center(child: Text("Or")),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  OutlinedButton(
                    onPressed: () {
                      // Handle Apple sign in
                    },
                    child: const Text("Apple Account"),
                  ),
                  OutlinedButton(
                    onPressed: () {
                      // Handle Google sign in
                    },
                    child: const Text("Google Account"),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/register',
                    ); // Navigate to RegisterScreen
                  },
                  child: const Text("Create an Account"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
