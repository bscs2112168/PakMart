import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pakmartadmin/features/users-info/model/user_model.dart';

class ModernUserBottomSheet extends StatelessWidget {
  final UserModel user;

  const ModernUserBottomSheet({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(25),
              topRight: Radius.circular(25),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 20,
                offset: Offset(0, -5),
              ),
            ],
          ),
          child: Column(
            children: [
              // Drag Handle
              Container(
                margin: const EdgeInsets.symmetric(vertical: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    spacing: 20,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // User Avatar & Header
                      _buildUserHeader(),

                      // User Details Cards
                      _buildInfoSection(),

                      // Action Buttons
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildUserHeader() {
    return Center(
      child: Column(
        children: [
          // Profile Image
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              gradient: LinearGradient(
                colors: [Colors.blue.shade400, Colors.purple.shade400],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child:
                user.imgURL != null && user.imgURL!.isNotEmpty
                    ? ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: Image.network(
                        user.imgURL!,
                        fit: BoxFit.cover,
                        errorBuilder:
                            (context, error, stackTrace) => const Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 50,
                            ),
                      ),
                    )
                    : const Icon(Icons.person, color: Colors.white, size: 50),
          ),

          const SizedBox(height: 16),

          // Username
          Text(
            user.username ?? "Unknown User",
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 4),

          // User ID Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.blue.shade200),
            ),
            child: Text(
              "ID: ${user.id ?? 'N/A'}",
              style: TextStyle(
                color: Colors.blue.shade700,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "User Information",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),

        const SizedBox(height: 16),

        _buildInfoCard(
          icon: Icons.email_outlined,
          title: "Email Address",
          value: user.email ?? "Not provided",
          color: Colors.green,
          canCopy: true,
        ),

        const SizedBox(height: 12),

        _buildInfoCard(
          icon: Icons.location_on_outlined,
          title: "Address",
          value: user.address ?? "Not provided",
          color: Colors.orange,
          canCopy: true,
        ),

        const SizedBox(height: 12),

        _buildInfoCard(
          icon: Icons.lock_outline,
          title: "Password",
          value: user.password != null ? "••••••••" : "Not set",
          color: Colors.red,
          isPassword: true,
        ),

        const SizedBox(height: 12),

        _buildInfoCard(
          icon: Icons.image_outlined,
          title: "Profile Image",
          value:
              user.imgURL != null && user.imgURL!.isNotEmpty
                  ? "Image available"
                  : "No image",
          color: Colors.purple,
          canCopy: user.imgURL != null && user.imgURL!.isNotEmpty,
          copyValue: user.imgURL,
        ),
      ],
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
    bool canCopy = false,
    bool isPassword = false,
    String? copyValue,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade600,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),

          if (canCopy && !isPassword)
            GestureDetector(
              onTap: () => _copyToClipboard(copyValue ?? value),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.copy, color: color, size: 18),
              ),
            ),
        ],
      ),
    );
  }

  void _copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    // You can add a snackbar here to show copy confirmation
  }
}
