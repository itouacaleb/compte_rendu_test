import 'package:flutter/material.dart';

class PhotoButton extends StatelessWidget {
  final VoidCallback onPressed;

  const PhotoButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 58,
        width: 253,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Color(0xFF2248B9), width: 1.5),
          borderRadius: BorderRadius.circular(50), // arrondi pill
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.camera_alt, color: Color(0xFF2248B9)),
            SizedBox(width: 8),
            Text(
              "Prendre une photo du colis",
              style: TextStyle(
                color: Color(0xFF2248B9),
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
