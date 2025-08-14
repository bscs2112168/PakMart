import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pakmartadmin/data/app_url/app_url.dart';
import 'package:pakmartadmin/data/network/network_services.dart';
import 'package:pakmartadmin/features/users-info/model/user_model.dart';

final usersProvider = FutureProvider<List<UserModel>>((ref) async {
  NetworkServicesApi networkServicesApi = NetworkServicesApi();

  final List<dynamic> response = await networkServicesApi.getApi(
    AppUrl.GET_ALL_USERS,
  );

  final users =
      response.map((userJson) => UserModel.fromJson(userJson)).toList();

  return users;
});
