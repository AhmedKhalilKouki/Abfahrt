import 'package:flutter/material.dart';
import'passwordForgotten_screen.dart';
import'package:abfahrt/screens/register_screen.dart';
import 'dashboard_screen.dart';
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Welcome to Abfahrt',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Your journey to a new license begins here!',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 32),
              Row(
                children: const [
                  Icon(Icons.directions_car, size: 48, color: Colors.blue),
                  SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      'Welcome Back!...\nJoin our community of learners!',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              const Text("Email", style: TextStyle(fontWeight: FontWeight.bold)),
              const TextField(
                decoration: InputDecoration(
                  hintText: 'Enter your email',
                  helperText: "We'll never share your email.",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              const Text("Password", style: TextStyle(fontWeight: FontWeight.bold)),
              const TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Enter your password',
                  helperText: "Make it secure!",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  TextButton(onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const PasswordForgottenScreen()),
                    );

                  }, child: const Text('Forgot Password?')),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(context,MaterialPageRoute(builder: (context)=>const DashboardScreen()),
                      );


                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
                    child: const Text('Log In'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Center(child: Text('Or')),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {

                      },
                      icon: const Icon(Icons.apple),
                      label: const Text('Apple Account'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {

                      },
                      icon: const Icon(Icons.g_mobiledata),
                      label: const Text('Google Account'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: ()

                {Navigator.push(
                  context,MaterialPageRoute(builder: (context)=>const RegisterScreen()),
                );
                  },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(),
                ),
                child: const Center(child: Text('Switch to Register')),
              ),
              const SizedBox(height: 32),
              Center(
                child: Column(
                  children: const [
                    Icon(Icons.phone, size: 24),
                    SizedBox(height: 4),
                    Text('Contact Us'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}