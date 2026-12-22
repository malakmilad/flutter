class Variables {
  List<VariableProduct> variables = [];
  Variables.fromArray(List<dynamic> list) {
    for (var element in list) {
      variables.add(VariableProduct.formJson(element));
    }
  }
}

class VariableProduct {
  int? id;
  String? sku;
  String? price;
  String? regularPrice;
  String? salePrice;
  List<Attributes> attributes;
  VariableProduct({
    required this.id,
    required this.sku,
    required this.price,
    required this.regularPrice,
    required this.salePrice,
    required this.attributes,
  });
  factory VariableProduct.formJson(Map<String, dynamic> json) {
    List<dynamic> attributesJson = json['attributes'];
    List<Attributes> attributes = attributesJson
        .map((attributesJson) => Attributes.fromJson(attributesJson))
        .toList();
    return VariableProduct(
      id: json['id'],
      sku: json['sku'],
      price: json['price'],
      regularPrice: json['regular_price'],
      salePrice: json['sale_price'],
      attributes: attributes,
    );
  }
}

class Attributes {
  int? id;
  String? name;
  String? option;
  Attributes({
    required this.id,
    required this.name,
    required this.option,
  });
  factory Attributes.fromJson(Map<String, dynamic> json) {
    return Attributes(
      id: json['id'],
      name: json['name'],
      option: json['option'],
    );
  }
}
