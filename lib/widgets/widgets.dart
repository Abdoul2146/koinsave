import 'package:flutter/material.dart';

const Color koinsaveGreen = Color(0xFF4CAF50);
const Color koinsaveDarkGray = Color(0xFF1E1E1E);
const Color koinsaveAccentGreen = Color(
  0xFF8BC34A,
); // A lighter green for the logo/accents

// Helper widget to build the field label
Widget buildLabel(String text) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8.0),
    child: Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.w600,
        color: koinsaveDarkGray,
      ),
    ),
  );
}

// Responsive Input Field
Widget buildInputField({
  required TextEditingController controller,
  required String hint,
  required IconData icon,
  TextInputType keyboardType = TextInputType.text,
  bool obscureText = false,
  Widget? suffixIcon,
  String? Function(String?)? validator,
}) {
  return LayoutBuilder(
    builder: (context, constraints) {
      double horizontalPadding = constraints.maxWidth > 400 ? 16.0 : 12.0;
      double iconSize = constraints.maxWidth > 400 ? 24.0 : 20.0;

      return TextFormField(
        controller: controller,
        keyboardType: keyboardType,

        obscureText: obscureText,
        validator: validator,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.grey.shade100,
          contentPadding: EdgeInsets.symmetric(
            vertical: 16.0,
            horizontal: horizontalPadding,
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 10.0, right: 10.0),

            child: Icon(icon, color: Colors.grey.shade600, size: iconSize),
          ),
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide.none,
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: const BorderSide(color: koinsaveGreen, width: 1.5),
          ),

          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: const BorderSide(color: Colors.red, width: 1.0),
          ),
        ),
      );
    },
  );
}

// Helper widget specifically for Password fields (kept for compatibility)
Widget buildPasswordField({
  required TextEditingController controller,
  required String hint,
  required bool obscureText,
  required VoidCallback onToggle,
  String? Function(String?)? validator,
}) {
  return LayoutBuilder(
    builder: (context, constraints) {
      double horizontalPadding = constraints.maxWidth > 400 ? 16.0 : 12.0;
      double iconSize = constraints.maxWidth > 400 ? 24.0 : 20.0;

      return TextFormField(
        controller: controller,
        obscureText: obscureText,
        validator: validator,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.grey.shade100,
          contentPadding: EdgeInsets.symmetric(
            vertical: 16.0,
            horizontal: horizontalPadding,
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 10.0, right: 10.0),
            child: Icon(
              Icons.lock_outline,
              color: Colors.grey.shade600,
              size: iconSize,
            ),
          ),
          suffixIcon: IconButton(
            icon: Icon(
              obscureText ? Icons.visibility_off : Icons.visibility,
              color: Colors.grey,
            ),
            onPressed: onToggle,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: BorderSide(color: Colors.grey.shade100, width: 1.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: const BorderSide(color: koinsaveGreen, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: const BorderSide(color: Colors.red, width: 1.0),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: const BorderSide(color: Colors.red, width: 1.5),
          ),
        ),
      );
    },
  );
}

Widget buildActionButton(
  IconData icon,
  String label,
  Color iconColor,
  Color backgroundColor,
  VoidCallback onTap,
) {
  return Expanded(
    child: ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, color: iconColor),
      label: Text(
        label,
        style: TextStyle(
          color: iconColor,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        side: BorderSide.none,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 18.0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}
