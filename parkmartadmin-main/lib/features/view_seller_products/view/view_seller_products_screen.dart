import 'package:flutter/material.dart';

import 'package:pakmartadmin/features/view_seller_products/view/widgets/list_of_products.dart';
import 'package:pakmartadmin/service/shared_prefs.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ViewSellerProductsScreen extends StatelessWidget {
  const ViewSellerProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Seller Products")),
      body: ListOfProducts(),
    );
  }
}
