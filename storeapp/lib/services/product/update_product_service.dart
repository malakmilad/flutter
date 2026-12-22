import 'package:storeapp/helpers/api.dart';
import 'package:storeapp/models/product/product_model.dart';

class UpdateProductService {
  Future<ProductModel> updateProduct({
    required String title,
    required String price,
    required String desc,
    required String image,
    required String category,
  }) async {
    Map<String, dynamic> data = await Api().put(
      url: 'https://fakestoreapi.com/products/:id',
      body: {
        'title': title,
        'price': price,
        'description': desc,
        'image': image, //i.pravatar.cc
        'category': category
      },
    );
    return ProductModel.fromjson(data);
  }
}
