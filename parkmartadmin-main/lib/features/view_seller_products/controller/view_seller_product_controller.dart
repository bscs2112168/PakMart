import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pakmartadmin/data/app_url/app_url.dart';
import 'package:pakmartadmin/data/network/network_services.dart';
import 'package:pakmartadmin/features/seller-info/model/seller_model.dart';
import 'package:pakmartadmin/features/view_seller_products/model/product_model.dart';
import 'package:pakmartadmin/service/shared_prefs.dart';

// final sellerProducts = FutureProvider.autoDispose<List<Product>>((ref) async {
//   NetworkServicesApi networkServicesApi = NetworkServicesApi();

//   final sellerId = SharedPrefs().getUserId();

//   if (sellerId == null) {
//     return [];
//   }

//   final jsonData = await networkServicesApi.getApi(
//     AppUrl.getSellerProductsUrl(sellerId),
//   );

//   print(jsonData);

//   if (jsonData['message'] == "No products found for this seller.") {
//     return [];
//   }

//   final List<Product> products =
//       jsonData.map((productJson) => Product.fromJson(productJson)).toList();

//   return products;
// });

final sellerProducts = FutureProvider.autoDispose<List<Product>>((ref) async {
  NetworkServicesApi networkServicesApi = NetworkServicesApi();

  final sellerId = SharedPrefs().getUserId();

  if (sellerId == null) {
    return [];
  }

  final url = AppUrl.getSellerProductsUrl(sellerId);

  final response = await networkServicesApi.getApi(url);

  if (response is List) {
    return response.map((jsonObj) => Product.fromJson(jsonObj)).toList();
  }

  return [];
});
