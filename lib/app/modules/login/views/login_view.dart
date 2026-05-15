import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),

          child: Column(
            children: [
              const SizedBox(height: 40),

              /// IMAGE
              Center(
                child: Container(
                  width: 140,
                  height: 140,

                  decoration: BoxDecoration(
                    shape: BoxShape.circle,

                    image: const DecorationImage(
                      image: NetworkImage(
                        "https://images.unsplash.com/photo-1591604129939-f1efa4d9f7fa?q=80&w=1000&auto=format&fit=crop",
                      ),
                      fit: BoxFit.cover,
                    ),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.15),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// TITLE
              const Text(
                "Welcome Back",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff6B4F3B),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Login to continue your journey",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 40),

              /// EMAIL
              const Align(
                alignment: Alignment.centerLeft,

                child: Text(
                  "Email",
                  style: TextStyle(
                    color: Color(0xff6B4F3B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              TextField(
                decoration: InputDecoration(
                  hintText: "Enter your email",

                  filled: true,
                  fillColor: const Color(0xffEFE1CF),

                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// PASSWORD
              const Align(
                alignment: Alignment.centerLeft,

                child: Text(
                  "Password",
                  style: TextStyle(
                    color: Color(0xff6B4F3B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              TextField(
                obscureText: true,

                decoration: InputDecoration(
                  hintText: "Enter your password",

                  filled: true,
                  fillColor: const Color(0xffEFE1CF),

                  suffixIcon: const Icon(
                    Icons.remove_red_eye_outlined,
                    color: Colors.grey,
                  ),

                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              /// FORGOT PASSWORD
              Align(
                alignment: Alignment.centerRight,

                child: GestureDetector(
                  onTap: () {},

                  child: const Text(
                    "Forgot Password?",
                    style: TextStyle(
                      color: Color(0xffC79A6B),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// BUTTON
              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff7A5A3A),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  onPressed: () {},

                  child: const Text(
                    "Login",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// REGISTER
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(color: Colors.grey),
                  ),

                  GestureDetector(
                    onTap: () {
                      // Get.toNamed(Routes.REGISTER);
                    },

                    child: const Text(
                      "Register",
                      style: TextStyle(
                        color: Color(0xffC79A6B),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),

              const Spacer(),

              /// BOTTOM LINE
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(width: 50, height: 1, color: Colors.brown.shade100),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),

                    child: Icon(
                      Icons.local_florist_outlined,
                      size: 14,
                      color: Colors.brown.shade100,
                    ),
                  ),

                  Container(width: 50, height: 1, color: Colors.brown.shade100),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
