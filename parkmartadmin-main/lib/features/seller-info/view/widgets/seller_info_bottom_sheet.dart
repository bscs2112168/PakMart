import 'package:flutter/material.dart';
import 'package:pakmartadmin/features/seller-info/model/seller_model.dart';

class SellerInfoBottomSheet extends StatelessWidget {
  final Seller seller;

  const SellerInfoBottomSheet({super.key, required this.seller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Wrap(
        children: [
          Center(
            child: Container(
              height: 5,
              width: 40,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          Text(
            'Seller Information',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildInfoTile(Icons.person, 'Name', seller.name),
          _buildInfoTile(Icons.email, 'Email', seller.email),
          _buildInfoTile(Icons.phone, 'Phone', seller.phoneNo),
          _buildInfoTile(Icons.credit_card, 'CNIC', seller.cnic),
          _buildInfoTile(
            Icons.location_on,
            'Address',
            seller.residentialAddress,
          ),
          _buildInfoTile(Icons.store, 'Store Name', seller.storeName),
          if (seller.id != null)
            _buildInfoTile(Icons.badge, 'Seller ID', seller.id!),
        ],
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String label, String value) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      subtitle: Text(value),
    );
  }
}
