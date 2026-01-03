import 'package:flutter/material.dart';
import 'package:project/core/data/models/category_model.dart';
import 'package:project/core/data/models/shopping_item_model.dart';
import 'package:project/ui/shared/widgets/customcard.dart';

class CategoryDetailsScreen extends StatelessWidget {
  final CategoryModel category;
  final List<ShoppingItemModel> products;

  const CategoryDetailsScreen({
    super.key,
    required this.category,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //   resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text(
          category.categoryname ?? 'فئة',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // --- صورة الفئة الدائرية ---
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.grey[200],
              backgroundImage:
                  category.image != null && category.image!.isNotEmpty
                  ? AssetImage(category.image!)
                  : null,
              child: category.image == null || category.image!.isEmpty
                  ? const Icon(Icons.category, size: 40, color: Colors.grey)
                  : null,
            ),

            const SizedBox(height: 12),

            // --- اسم الفئة (مكرر لتأكيد) ---
            Text(
              category.categoryname ?? '---',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 8),

            // --- عدد المنتجات ---
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${products.length} منتج${products.length != 1 ? "ات" : ""}',
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.blue,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // --- عنوان قسم المنتجات ---
            if (products.isNotEmpty) const SizedBox(height: 12),

            // --- عرض المنتجات ---
            Expanded(
              child: products.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.inbox_outlined,
                            size: 60,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'لا توجد منتجات',
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        ],
                      ),
                    )
                  : GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.85,
                          ),
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        final item = products[index];
                        return CustomCard(
                          title: item.title ?? 'بدون عنوان',
                          descreption: item.descreption ?? 'لا يوجد وصف',
                          image: item.image ?? 'll',
                          count: item.count?.toString() ?? '0',
                          isAvilable: item.isAvilable ?? false,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
