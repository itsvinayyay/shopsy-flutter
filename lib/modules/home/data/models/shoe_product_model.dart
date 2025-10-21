class ShoeProductModel {
  int? id;
  String? name;
  String? priceCurrency;
  int? price;
  String? image;
  String? description;
  String? brand;

  ShoeProductModel({
    this.id,
    this.name,
    this.priceCurrency,
    this.price,
    this.image,
    this.description,
    this.brand,
  });

  ShoeProductModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    priceCurrency = json['price_currency'];
    price = json['price'];
    image = json['image'];
    description = json['description'];
    brand = json['brand'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['price_currency'] = priceCurrency;
    data['price'] = price;
    data['image'] = image;
    data['description'] = description;
    data['brand'] = brand;
    return data;
  }
}
