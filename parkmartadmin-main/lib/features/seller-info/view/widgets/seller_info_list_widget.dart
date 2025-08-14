import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pakmartadmin/config/components/loading_indicator_component.dart';
import 'package:pakmartadmin/config/components/onError_component.dart';
import 'package:pakmartadmin/features/seller-info/controller/seller_provider.dart';
import 'package:pakmartadmin/features/seller-info/view/widgets/seller_info_bottom_sheet.dart';
import 'package:pakmartadmin/features/view_more/view/view_more_screen.dart';
import 'package:pakmartadmin/utils/utils.dart';

class SellerInfoList extends ConsumerWidget {
  const SellerInfoList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the FutureProvider
    final sellersAsync = ref.watch(sellerProvider);

    return sellersAsync.when(
      data:
          (sellers) => ListView.builder(
            padding: EdgeInsets.all(10),
            itemCount: sellers.length,
            itemBuilder:
                (context, index) => Padding(
                  padding: EdgeInsets.all(10),
                  child: ListTile(
                    onTap: () {
                      Utils.showbottomSheet(
                        context,
                        SellerInfoBottomSheet(seller: sellers[index]),
                      );
                    },
                    trailing: TextButton(
                      onPressed: () {
                        Utils.push(
                          context,
                          ViewMoreScreen(
                            sellerId: sellers[index].id.toString(),
                          ),
                        );
                      },
                      child: Text("View more"),
                    ),
                    leading: Icon(Icons.person),
                    title: Text(sellers[index].name),
                    subtitle: Text(sellers[index].id.toString()),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(color: Colors.green),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    tileColor: Colors.green.withAlpha(90),
                  ),
                ),
          ),

      loading: () => LoadingIndicator(msg: "Loading sellers"),

      error:
          (error, stackTrace) => ErrorRetryWidget(
            error: error,
            stackTrace: stackTrace,
            onRetry: () => ref.refresh(sellerProvider),
            title: 'Failed to load sellers',
          ),
    );
  }
}
