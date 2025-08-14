import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pakmartadmin/features/view_analytics/model/user_analytics_model.dart';
import 'package:pakmartadmin/features/view_analytics/repo/user_analytics_repo.dart';

final userAnalyticsStreamProvider = StreamProvider.autoDispose((ref) {
  const interval = Duration(seconds: 10); // Poll every 10 seconds
  final controller = StreamController<UserAnalyticsModel>();

  Timer? timer;

  Future<void> fetchAndAdd() async {
    final data = await UserAnalyticsRepoHttp().fetchUserAnalytics();

    controller.add(data);
  }

  fetchAndAdd(); // Initial fetch

  timer = Timer.periodic(interval, (_) {
    fetchAndAdd();
  });

  ref.onDispose(() {
    timer?.cancel();
    controller.close();
  });

  return controller.stream;
});
