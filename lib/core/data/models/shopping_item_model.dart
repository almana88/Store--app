import 'dart:convert';

class ShoppingItemModel {
  int? id;
  String? title;
  String? descreption;
  String? count;
  String? image;
  bool? isAvilable;
  String? categoryName;
  // double? price;

  ShoppingItemModel({
    this.id,
    this.title,
    this.descreption,
    this.count,
    this.image,
    this.isAvilable,
    this.categoryName,
  });

  ShoppingItemModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    descreption = json['descreption'];
    image = json['image'];
    count = json['count'];
    categoryName = json['categoryName'];
    isAvilable = json['isAvilable'];

    // price = json['price'] is double
    //     ? json['price']
    //     : double.parse(json['price'].toString());
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['title'] = title;
    data['descreption'] = descreption;
    data["count"] = count;
    data["isAvilable"] = isAvilable;
    data["image"] = image;
    data["categoryName"] = categoryName;
    // data['price'] = this.price;
    return data;
  }

  static Map<String, dynamic> toMap(ShoppingItemModel model) {
    return {
      'id': model.id,
      'title': model.title,
      'descreption': model.descreption,
      "image": model.image,
      "isAvilable": model.isAvilable,
      "count": model.count,
      "categoryName": model.categoryName,

      // 'price': model.price,
    };
  }

  static String encode(List<ShoppingItemModel> list) => json.encode(
    list
        .map<Map<String, dynamic>>(
          (element) => ShoppingItemModel.toMap(element),
        )
        .toList(),
  );

  static List<ShoppingItemModel> decode(String strList) =>
      (json.decode(strList) as List<dynamic>)
          .map<ShoppingItemModel>((item) => ShoppingItemModel.fromJson(item))
          .toList();
}



// object => json => string
// object <= json <= string