import 'package:flutter/material.dart';

class CustomTextFormFeild extends StatelessWidget {
  const CustomTextFormFeild({
    super.key,
    this.titleorname,
    this.controller,
    required this.fieldName,
    this.isRequired = true, // ← إضافة خاصية جديدة
  });

  final TextEditingController? controller;
  final String fieldName;
  final String? titleorname;
  final bool isRequired; // ← تحديد ما إذا كان الحقل إلزاميًا

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: 20),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          hintText: titleorname,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(100)),
        ),
        validator: isRequired
            ? (value) {
                if (value == null || value.isEmpty) {
                  return "please enter the $fieldName";
                }
                return null;
              }
            : null, // ← إذا wasn't required, فلا يوجد validator
      ),
    );
  }
}
