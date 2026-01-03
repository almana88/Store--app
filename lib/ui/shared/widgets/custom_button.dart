import 'package:flutter/material.dart';
import 'package:project/ui/screens/homepage_screen/homepage.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.title,
    this.backgroundColor,
    this.iconName,
  });

  final String? title;
  final Color? backgroundColor;
  final String? iconName;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: backgroundColor),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Homepage()),
        );
      },
      child: iconName != null
          ? Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.save),
                SizedBox(width: 20),
                Text(
                  title ?? "No Title",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ],
            )
          : Text(
              title ?? "",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
    );
  }
}
