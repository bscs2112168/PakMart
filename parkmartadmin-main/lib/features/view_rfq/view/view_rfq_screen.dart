import 'package:flutter/material.dart';
import 'package:pakmartadmin/features/view_rfq/view/widgets/rfq_list.dart';

class ViewRfQScreen extends StatelessWidget {
  const ViewRfQScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Seller RFQs")),
      body: RFQList(),
    );
  }
}
