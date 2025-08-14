import 'package:flutter/material.dart';
import 'package:pakmartadmin/config/components/info_box_component.dart';
import 'package:pakmartadmin/features/view_analytics/view/view_seller_analytics.dart';
import 'package:pakmartadmin/features/view_rfq/view/view_rfq_screen.dart';
import 'package:pakmartadmin/features/view_seller_products/view/view_seller_products_screen.dart';
import 'package:pakmartadmin/service/shared_prefs.dart';
import 'package:pakmartadmin/utils/utils.dart';

class ViewMoreScreen extends StatefulWidget {
  const ViewMoreScreen({super.key, required this.sellerId});

  final String sellerId;

  @override
  State<ViewMoreScreen> createState() => _ViewMoreScreenState();
}

class _ViewMoreScreenState extends State<ViewMoreScreen> {
  @override
  void initState() {
    super.initState();

    // Async initialization after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await SharedPrefs().init();
      await SharedPrefs().saveSellerId(widget.sellerId);
    });
  }

  @override
  void dispose() {
    SharedPrefs().clearUserId(); // Cleanup
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('View More'), centerTitle: true),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InfoBoxWidget(
                title: "View RFQ",
                onTap: () {
                  Utils.push(context, ViewRfQScreen());
                },
              ),
              const SizedBox(height: 10),
              InfoBoxWidget(
                title: "View Seller Products",
                onTap: () {
                  Utils.push(context, const ViewSellerProductsScreen());
                },
              ),
              const SizedBox(height: 10),
              InfoBoxWidget(
                title: "View Seller Analytics",
                onTap: () {
                  Utils.push(context, ViewSellerAnalytics());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
