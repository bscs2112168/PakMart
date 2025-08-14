import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pakmartadmin/data/app_url/app_url.dart';
import 'package:pakmartadmin/data/network/network_services.dart';
import 'package:pakmartadmin/features/seller-info/model/seller_model.dart';

final sellerProvider = FutureProvider<List<Seller>>((ref) async {
  NetworkServicesApi networkServicesApi = NetworkServicesApi();

  final jsonData = await networkServicesApi.getApi(AppUrl.GET_ALL_SELLERS);

  final sellerData = jsonData['data'] as List;

  final sellers = sellerData.map((json) => Seller.fromJson(json)).toList();

  return sellers;
});
