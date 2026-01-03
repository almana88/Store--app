// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:project/core/data/models/category_model.dart';
import 'package:project/core/data/repository/shared_preference_repository.dart';
import 'package:project/ui/screens/homepage_screen/homepage.dart';
import 'package:project/ui/shared/widgets/customtextfromfield.dart';

class AddCatogery extends StatefulWidget {
  const AddCatogery({super.key});

  @override
  State<AddCatogery> createState() => _AddCatogeryState();
}

class _AddCatogeryState extends State<AddCatogery> {
  late TextEditingController _NameCategoryController;
  late TextEditingController _CountProductController;
  late TextEditingController _imageController;
  final _SecondformKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _NameCategoryController = TextEditingController();
    _CountProductController = TextEditingController();
    _imageController = TextEditingController();
  }

  @override
  void dispose() {
    _NameCategoryController.dispose();
    _CountProductController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  void _savecategory() async {
    if (_SecondformKey.currentState!.validate()) {
      final String name = _NameCategoryController.text.trim();
      final String countproduct = _CountProductController.text.trim();
      final String imageUrl = _imageController.text.trim();

      if (name.isEmpty) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("يرجى إدخال اسم الفئة")));
        return;
      }
      if (imageUrl.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("يرجى إدخال اسم الصورة (بدون .png)")),
        );
        return;
      }
      final String assetPath = 'assets/images/$imageUrl.png';

      final String finalCount = countproduct.isEmpty ? "0" : countproduct;

      try {
        final List<CategoryModel> currentListcategory = storage
            .getCategoryList();

        final existing = currentListcategory.any(
          (cat) => cat.categoryname == name,
        );
        if (existing) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text("الفئة موجودة مسبقًا")));
          return;
        }

        final newItem = CategoryModel(
          categoryname: name,
          productcount: finalCount,
          image: assetPath,
        );

        currentListcategory.add(newItem);
        storage.setCategoryList(currentListcategory);

        if (!mounted) return;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => Homepage()),
        );
      } catch (e) {
        print("❌ خطأ في الحفظ: $e");
        if (!mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("خطأ: $e")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Category"),
        backgroundColor: Colors.cyan,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 25),
        children: [
          Form(
            key: _SecondformKey,
            child: Column(
              children: [
                CustomTextFormFeild(
                  controller: _NameCategoryController,
                  titleorname: "Enter the Name",
                  isRequired: true,
                  fieldName: 'Name',
                ),
                const SizedBox(height: 20),
                CustomTextFormFeild(
                  controller: _CountProductController,
                  titleorname: "Enter The ProductCount",

                  isRequired: false,
                  fieldName: 'CountProduct',
                ),
                const SizedBox(height: 30),

                CustomTextFormFeild(
                  controller: _imageController,
                  titleorname: "Enter The Image",

                  isRequired: true,
                  fieldName: 'CountProduct',
                ),
                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {
                    _savecategory();
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.amber,
                  ),
                  child: const Text("Save Category"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
