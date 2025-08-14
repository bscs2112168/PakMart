import 'package:flutter/material.dart';
import 'package:pakmartadmin/config/components/modern_user_card.dart';
import 'package:pakmartadmin/features/users-info/model/user_model.dart';
import 'package:pakmartadmin/features/users-info/view/widgets/user_bottom_sheet.dart';
import 'package:pakmartadmin/utils/utils.dart';

class ModernUserList extends StatelessWidget {
  final List<UserModel> users;

  const ModernUserList({super.key, required this.users});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: users.length,
      itemBuilder:
          (context, index) => ModernUserCard(
            user: users[index],
            index: index,
            onPress:
                () => Utils.showbottomSheet(
                  context,
                  ModernUserBottomSheet(user: users[index]),
                ),
          ),
    );
  }
}
