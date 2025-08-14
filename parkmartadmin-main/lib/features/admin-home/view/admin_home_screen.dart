import 'package:flutter/material.dart';
import 'package:pakmartadmin/config/components/info_box_component.dart';
import 'package:pakmartadmin/features/seller-info/view/seller_info_screen.dart';
import 'package:pakmartadmin/features/users-info/view/user_info.dart';
import 'package:pakmartadmin/utils/utils.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InfoBoxWidget(
              title: 'Seller Info',
              onTap: () {
                Utils.push(context, SellerInfoScreen());
              },
            ),
            const SizedBox(height: 20),
            InfoBoxWidget(
              title: 'User Info',
              onTap: () {
                Utils.push(context, UserInfoScreen());
              },
            ),
          ],
        ),
      ),
    );
  }
}
