import 'package:blog_app/core/theme/color_pallate.dart';
import 'package:flutter/material.dart';

class AuthButton extends StatelessWidget {
  final String buttonText;
  final VoidCallback onPressed;
  const AuthButton({super.key, required this.buttonText, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(colors: [
          AppPallete.gradient1,
          AppPallete.gradient2,
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight
        ),
      ),
      child: ElevatedButton(
        onPressed: onPressed, 
        
        style: ElevatedButton.styleFrom(
          minimumSize: Size(399, 50),
          maximumSize: Size(double.infinity, 50),
          backgroundColor: AppPallete.transparentColor,
          shadowColor: Colors.transparent
        ),
        child: Text(buttonText, style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold
        ),),
      ),
    );
  }
}
