import 'package:pakmartadmin/data/app_url/app_url.dart';
import 'package:pakmartadmin/data/network/network_services.dart';
import 'package:pakmartadmin/features/view_analytics/model/user_analytics_model.dart';
import 'package:pakmartadmin/service/shared_prefs.dart';

abstract class UserAnalyticsRepo {
  Future<UserAnalyticsModel> fetchUserAnalytics();
}

class UserAnalyticsRepoHttp implements UserAnalyticsRepo {
  @override
  Future<UserAnalyticsModel> fetchUserAnalytics() async {
    final sellerId = SharedPrefs().getUserId();

    final url = AppUrl.fetchUserAnalyticsUrl(sellerId!);

    final response = await NetworkServicesApi().getApi(url);

    return UserAnalyticsModel.fromJson(response['statusCounts']);
  }
}
