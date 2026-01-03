import 'dart:convert';

import 'package:project/core/data/models/category_model.dart';
import 'package:project/core/data/models/shopping_item_model.dart';
import 'package:project/core/enums/data_type.dart';
import 'package:project/main.dart';

final SharedPreferencesRepository storage =
    SharedPreferencesRepository.instance;

class SharedPreferencesRepository {
  static final SharedPreferencesRepository _instance =
      SharedPreferencesRepository._internal();
  static SharedPreferencesRepository get instance => _instance;
  SharedPreferencesRepository._internal();

  static const String prefFirstLaunch = 'PREF_FIRST_LAUNCH';
  static const String shoppingItem = 'PREF_SHOPPING_ITEM';

  static const String shoppingList = 'PREF_SHOPPING_LIST';
  static const String categoryList = 'PREF_CATEGORY_LIST';

  void setShoppingList(List<ShoppingItemModel> list) {
    setPreference(
      dataType: DataType.STRING,
      key: shoppingList,
      value: ShoppingItemModel.encode(list),
    );
  }

  List<ShoppingItemModel> getShoppingList() {
    if (globalSharedPrefs!.containsKey(shoppingList)) {
      return ShoppingItemModel.decode(getPreference(key: shoppingList));
    } else {
      return [];
    }
  }

  // ✅ تم تعديل هذه الدالة
  void setCategoryList(List<CategoryModel> list) {
    final String jsonString = jsonEncode(
      list.map((category) => category.toJson()).toList(),
    );
    setPreference(
      dataType: DataType.STRING,
      key: categoryList,
      value: jsonString,
    );
  }

  // ✅ تم تعديل هذه الدالة
  List<CategoryModel> getCategoryList() {
    if (globalSharedPrefs!.containsKey(categoryList)) {
      final String jsonString = getPreference(key: categoryList);
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList
          .map((json) => CategoryModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } else {
      return [];
    }
  }

  void setShoppingItem(ShoppingItemModel item) {
    setPreference(
      dataType: DataType.STRING,
      key: shoppingItem,
      value: jsonEncode(item.toJson()),
    );
  }

  ShoppingItemModel? getShoppingItem() {
    if (globalSharedPrefs!.containsKey(shoppingItem)) {
      return ShoppingItemModel.fromJson(
        jsonDecode(getPreference(key: shoppingItem)),
      );
    } else {
      return null;
    }
  }

  setFirstLaunch(bool value) {
    setPreference(dataType: DataType.BOOL, key: prefFirstLaunch, value: value);
  }

  bool getFirstLaunch() {
    if (globalSharedPrefs!.containsKey(prefFirstLaunch)) {
      return getPreference(key: prefFirstLaunch);
    } else {
      return true;
    }
  }

  setPreference({
    required DataType dataType,
    required String key,
    required dynamic value,
  }) async {
    switch (dataType) {
      case DataType.INT:
        await globalSharedPrefs!.setInt(key, value);
        break;
      case DataType.BOOL:
        await globalSharedPrefs!.setBool(key, value);
        break;
      case DataType.STRING:
        await globalSharedPrefs!.setString(key, value);
        break;
      case DataType.DOUBLE:
        await globalSharedPrefs!.setDouble(key, value);
        break;
      case DataType.LISTSTRING:
        await globalSharedPrefs!.setStringList(key, value);
        break;
    }
  }

  dynamic getPreference({required String key}) {
    return globalSharedPrefs!.get(key);
  }
}
