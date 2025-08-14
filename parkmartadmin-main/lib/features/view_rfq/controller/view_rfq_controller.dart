import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pakmartadmin/data/app_url/app_url.dart';
import 'package:pakmartadmin/data/network/network_services.dart';
import 'package:pakmartadmin/features/view_rfq/model/rfq_model.dart';
import 'package:pakmartadmin/service/shared_prefs.dart';

final rfqProvider = FutureProvider.autoDispose<List<RFQ>>((ref) async {
  NetworkServicesApi networkServicesApi = NetworkServicesApi();

  final sellerId = SharedPrefs().getUserId();

  if (sellerId == null) {
    return [];
  }

  final url = AppUrl.getTotalReceivedLeadsURL(sellerId);

  final response = await networkServicesApi.getApi(url);

  final List rfqs = response['rfqs'];

  return rfqs.map((rfq) => RFQ.fromJson(rfq)).toList();
});
