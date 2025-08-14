import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pakmartadmin/config/components/stat_card.dart';
import 'package:pakmartadmin/features/view_analytics/controller/usr_analytics_model.dart';

import 'package:pakmartadmin/features/view_analytics/model/user_analytics_model.dart';

class ViewSellerAnalytics extends ConsumerWidget {
  const ViewSellerAnalytics({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final analytics = ref.watch(userAnalyticsStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Seller Analytics")),
      body: analytics.when(
        data: (data) {
          return GridView(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            children: [
              StatCard(
                icon: Icons.access_time,
                iconBackgroundColor: Colors.orange,
                value: "${data.freshLeads}",
                label: 'Fresh Lead',
              ),
              StatCard(
                icon: Icons.check_circle,
                iconBackgroundColor: Colors.teal,
                value: "${data.orderReceived}",
                label: 'Order Received',
              ),
              StatCard(
                icon: Icons.check_circle_outline,
                iconBackgroundColor: Colors.green,
                value: "${data.orderClosed}",
                label: 'Order Closed',
              ),
              StatCard(
                icon: Icons.cancel,
                iconBackgroundColor: Colors.red,
                value: "${data.leadsRejected}",
                label: 'Leads Rejected',
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
