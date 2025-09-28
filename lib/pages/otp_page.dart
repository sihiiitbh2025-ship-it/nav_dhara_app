import 'package:flutter/material.dart';
import 'package:my_business_app/screens/signup_screen.dart';

class DialogBox extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  const DialogBox({
    super.key,
    required this.controller,
    required this.onSave,
    required this.onCancel,
  });

  @override
  State<DialogBox> createState() => _DialogBoxState();
}

class _DialogBoxState extends State<DialogBox> {
  bool _isOTPVisible = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      content: SingleChildScrollView(   // ✅ prevents overflow
        child: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 🌱 Farmer-friendly OTP Icon
              CircleAvatar(
                radius: 32,
                backgroundColor: Colors.green[100],
                child: const Icon(
                  Icons.lock_outline,
                  color: Colors.green,
                  size: 36,
                ),
              ),

              const SizedBox(height: 12),
              const Text(
                "OTP Verification",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                  color: Color(0xFF2E7D32),
                ),
              ),

              const SizedBox(height: 8),
              const Text(
                "Enter the OTP sent to your registered email",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 16),
              // 🔑 OTP Input Field
              TextField(
                controller: widget.controller,
                obscureText: !_isOTPVisible,
                textAlign: TextAlign.center,
                keyboardType: TextInputType.number,
                maxLength: 6,
                style: const TextStyle(
                  letterSpacing: 4,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                decoration: InputDecoration(
                  counterText: "",
                  hintText: "••••••",
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.green),
                  ),
                  prefixIcon: const Icon(Icons.verified, color: Colors.green),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _isOTPVisible = !_isOTPVisible;
                      });
                    },
                    icon: _isOTPVisible
                        ? const Icon(Icons.visibility, color: Colors.green)
                        : const Icon(Icons.visibility_off, color: Colors.grey),
                  ),
                ),
              ),

              const SizedBox(height: 12),
              // 🌾 Action Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      // TODO: Resend OTP function
                    },
                    child: const Text(
                      "Resend OTP",
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignUpScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                    ),
                    child: const Text(
                      "Verify OTP",
                      style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
