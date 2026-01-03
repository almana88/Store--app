// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:project/core/data/models/category_model.dart'; // ← أضف هذا الاستيراد
import 'package:project/core/data/models/shopping_item_model.dart';
import 'package:project/core/data/repository/shared_preference_repository.dart';
import 'package:project/ui/screens/homepage_screen/homepage.dart';
import 'package:project/ui/shared/widgets/customtextfromfield.dart';

class AddScreen extends StatefulWidget {
  final ShoppingItemModel? item;
  final int? index;

  const AddScreen({super.key, this.item, this.index});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  late TextEditingController _titleController;
  late TextEditingController _imageController;
  late TextEditingController _countController;
  late TextEditingController _descriptionController;
  bool _isAvailable = false;

  String? _selectedCategory;
  late List<CategoryModel> _categories;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _categories = storage.getCategoryList();

    if (widget.item != null) {
      _titleController = TextEditingController(text: widget.item!.title);
      _descriptionController = TextEditingController(
        text: widget.item!.descreption,
      );
      _countController = TextEditingController(text: widget.item!.count ?? "");
      _imageController = TextEditingController(text: widget.item!.image ?? "");
      _isAvailable = widget.item!.isAvilable ?? false;
      // ✅ تحميل الفئة المرتبطة بالمنتج (إذا كانت موجودة)
      _selectedCategory = widget.item!.categoryName;
    } else {
      _titleController = TextEditingController();
      _descriptionController = TextEditingController();
      _countController = TextEditingController();
      _imageController = TextEditingController();
      _isAvailable = false;
      _selectedCategory = null;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _imageController.dispose();
    _descriptionController.dispose();
    _countController.dispose();
    super.dispose();
  }

  void _saveItem() async {
    if (_formKey.currentState!.validate()) {
      final String title = _titleController.text.trim();
      final String count = _countController.text.trim();
      final String image = _imageController.text.trim();
      final String description = _descriptionController.text.trim();

      try {
        final List<ShoppingItemModel> currentList = storage.getShoppingList();

        final newItem = ShoppingItemModel(
          title: title,
          descreption: description,
          image: image,
          isAvilable: _isAvailable,
          count: count,
          categoryName: _selectedCategory,
        );

        if (widget.item != null && widget.index != null) {
          currentList[widget.index!] = newItem;
        } else {
          currentList.add(newItem);
        }

        storage.setShoppingList(currentList);

        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Homepage()),
        );
      } catch (e) {
        print("❌ خطأ في الحفظ: $e");
        if (!mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("حدث خطأ أثناء الحفظ: $e")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Text(widget.item != null ? "Edit Item" : "Add Item"),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 25),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  CustomTextFormFeild(
                    controller: _titleController,
                    titleorname: "Enter the title",
                    fieldName: 'Title',
                  ),
                  const SizedBox(height: 20),
                  CustomTextFormFeild(
                    controller: _descriptionController,
                    titleorname: "Enter the Description",

                    isRequired: false,
                    fieldName: 'Description',
                  ),
                  const SizedBox(height: 20),
                  CustomTextFormFeild(
                    controller: _imageController,
                    titleorname: "add the image",

                    isRequired: false,
                    fieldName: 'image',
                  ),
                  const SizedBox(height: 20),
                  CustomTextFormFeild(
                    controller: _countController,
                    titleorname: "Enter the count",

                    isRequired: false,
                    fieldName: 'count',
                  ),
                  Row(
                    children: [
                      const Text("isAvilable?"),
                      const Spacer(),
                      Switch(
                        value: _isAvailable,
                        onChanged: (bool value) {
                          setState(() {
                            _isAvailable = value;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  if (_categories.isNotEmpty)
                    DropdownButtonFormField<String>(
                      initialValue: _selectedCategory,
                      decoration: const InputDecoration(
                        labelText: 'اختر الفئة',
                        border: OutlineInputBorder(),
                      ),
                      items: _categories.map((cat) {
                        return DropdownMenuItem(
                          value: cat.categoryname,
                          child: Text(cat.categoryname ?? '---'),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedCategory = value;
                        });
                      },
                      validator: (value) =>
                          value == null ? 'الرجاء اختيار فئة' : null,
                    )
                  else
                    const Text("لا توجد فئات! يرجى إضافة فئة أولاً."),

                  const SizedBox(height: 30),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amberAccent,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    onPressed: _saveItem,
                    child: Text(widget.item != null ? "Update" : "Save"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
