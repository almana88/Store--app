import 'package:flutter/material.dart';
import 'package:project/core/data/models/category_model.dart';
import 'package:project/core/data/models/shopping_item_model.dart';
import 'package:project/core/data/repository/shared_preference_repository.dart';
import 'package:project/ui/screens/add_category/Add_Category.dart';
import 'package:project/ui/screens/add_screen/add_screen.dart';
import 'package:project/ui/screens/display_category/Category_detailes.dart';
import 'package:project/ui/shared/widgets/customcard.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<ShoppingItemModel> currentlist = [];
  List<CategoryModel> currentListcategory = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    setState(() {
      currentlist = storage.getShoppingList();
      currentListcategory = storage.getCategoryList();
    });
  }

  void _deleteItem(int index) {
    currentlist.removeAt(index);
    storage.setShoppingList(currentlist);
    setState(() {});
  }

  void _showAddConfirmationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Do You Want To Add Category Or Product?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => AddScreen()),
                ).then((_) => _loadData());
              },
              child: const Text("Product"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => AddCatogery()),
                ).then((_) => _loadData());
              },
              child: const Text(
                "Category",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteConfirmationDialog(int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Are You Sure To Delete This Product?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("No"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _deleteItem(index);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("✅ Deleted Successfuly")),
                );
              },
              child: const Text("Yes", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Homepage"),
        centerTitle: true,
        backgroundColor: Colors.lightBlue,
        actions: [
          IconButton(
            onPressed: _showAddConfirmationDialog,
            icon: const Icon(Icons.add, size: 30),
          ),
        ],
      ),
      body: currentlist.isEmpty && currentListcategory.isEmpty
          ? const Center(
              child: Text(
                "There's nothing yet 🙂",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(12),
              children: [
                // --- الفئات ---
                if (currentListcategory.isNotEmpty) ...[
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      'Categorys',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 160,
                    child: ListView.builder(
                      itemCount: currentListcategory.length,
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      itemBuilder: (context, index) {
                        final category = currentListcategory[index];
                        final key = ObjectKey(category);
                        int actualProductCount = currentlist
                            .where(
                              (product) =>
                                  product.categoryName == category.categoryname,
                            )
                            .length;
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          width: 125,
                          child: Card(
                            key: key,
                            clipBehavior: Clip.hardEdge,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            elevation: 2,
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => CategoryDetailsScreen(
                                      category:
                                          category, // ← تمرير الكائن الكامل
                                      products: currentlist
                                          .where(
                                            (p) =>
                                                p.categoryName ==
                                                category.categoryname,
                                          )
                                          .toList(),
                                    ),
                                  ),
                                );
                              },
                              splashColor: Colors.blue,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 85,
                                    child:
                                        category.image != null &&
                                            category.image!.isNotEmpty
                                        ? ClipRRect(
                                            borderRadius:
                                                const BorderRadius.vertical(
                                                  top: Radius.circular(14),
                                                ),
                                            child: Image.asset(
                                              // ✅ تم التغيير هنا
                                              category.image!,
                                              fit: BoxFit.cover,
                                              width: double.infinity,
                                              errorBuilder:
                                                  (context, error, stack) =>
                                                      Container(
                                                        color: Colors.grey[300],
                                                        child: const Icon(
                                                          Icons.error,
                                                          color: Colors.grey,
                                                        ),
                                                      ),
                                            ),
                                          )
                                        : Container(
                                            color: const Color(0xFFE3F2FD),
                                            child: const Center(
                                              child: Icon(
                                                Icons.category_outlined,
                                                color: Colors.blue,
                                                size: 32,
                                              ),
                                            ),
                                          ),
                                  ),
                                  const SizedBox(height: 6),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    child: Text(
                                      category.categoryname ?? 'غير معروف',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                        height: 1.3,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),

                                    child: Text(
                                      '$actualProductCount Product',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                        height: 1.2,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],

                // --- المنتجات ---
                if (currentlist.isNotEmpty) ...[
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.0),
                    child: Text(
                      'Products',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  GridView.builder(
                    shrinkWrap: true,
                    physics:
                        const NeverScrollableScrollPhysics(), //تعطيل التمرير
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 14,
                          childAspectRatio: 0.85, //العرض على الارتفاع
                        ),
                    itemCount: currentlist.length,
                    itemBuilder: (context, index) {
                      final item = currentlist[index];
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  AddScreen(item: item, index: index),
                            ),
                          ).then((_) => _loadData());
                        },
                        onLongPress: () => _showDeleteConfirmationDialog(index),
                        child: CustomCard(
                          title: item.title ?? 'بدون عنوان',
                          descreption: item.descreption ?? 'لا يوجد وصف',
                          image: item.image ?? 'assets/images/logo.png',
                          count: item.count?.toString() ?? '0',
                          isAvilable: item.isAvilable ?? false,
                        ),
                      );
                    },
                  ),
                ],
              ],
            ),
    );
  }
}
