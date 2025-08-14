import 'package:flutter/material.dart';
import 'package:pakmartadmin/features/seller-info/view/widgets/seller_info_list_widget.dart';

class SellerInfoScreen extends StatelessWidget {
  const SellerInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Seller Info")),
      body: SellerInfoList(),
    );
  }
}
