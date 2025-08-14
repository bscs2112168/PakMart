import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pakmartadmin/features/view_rfq/controller/view_rfq_controller.dart';
import 'package:pakmartadmin/features/view_rfq/view/widgets/lead_details.dart';
import 'package:pakmartadmin/utils/utils.dart';

class RFQList extends ConsumerWidget {
  const RFQList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rfqAsync = ref.watch(rfqProvider);

    return rfqAsync.when(
      data: (rfqs) {
        if (rfqs.isEmpty) {
          return const Center(child: Text("No RFQs found"));
        }

        return ListView.builder(
          itemCount: rfqs.length,
          itemBuilder: (context, index) {
            final rfq = rfqs[index];
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListTile(
                onTap: () {
                  Utils.showbottomSheet(context, LeadDetailsWidget(lead: rfq));
                  // You can show details using a bottom sheet or dialog here
                },
                tileColor: Colors.green[50],
                title: Text(rfq.title),
                subtitle: Text(rfq.title),
                trailing: Text(rfq.status!),
              ),
            );
          },
        );
      },
      error: (err, stack) => Center(child: Text("Error: $err")),
      loading: () => const Center(child: CircularProgressIndicator()),
    );
  }
}
