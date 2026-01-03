class CategoryModel {
  String? categoryname;
  String? desciption;
  String? productcount;
  String? id;
  String? image;

  CategoryModel({
    this.categoryname,
    this.desciption,

    this.productcount,
    this.id,
    this.image,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      categoryname: json['categoryname'],
      desciption: json['desciption'],
      productcount: json['productcount'],
      id: json['id'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'categoryname': categoryname,
      'desciption': desciption,
      'productcount': productcount,
      'id': id,
      'image': image,
    };
  }
}
