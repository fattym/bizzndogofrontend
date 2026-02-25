import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F5), // Light grey-green tint
      appBar: AppBar(
        title: const Text("SmartShop Manager", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.green.shade700,
        elevation: 0,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none, color: Colors.white)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Quick Stats Row
            Row(
              children: [
                _buildStatCard("Today's Sales", "Ksh 12,450", Icons.trending_up, Colors.green),
                const SizedBox(width: 12),
                _buildStatCard("Low Stock", "5 Items", Icons.warning_amber_rounded, Colors.orange),
              ],
            ),
            const SizedBox(height: 24),

            const Text("Quick Actions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            // 2. Large Scan Buttons (Scan-First Design)
            Row(
              children: [
                _buildActionButton(
                  context,
                  label: "Sell Item\n(Scan)",
                  icon: Icons.qr_code_scanner,
                  color: Colors.green.shade600,
                  onTap: () => _openScanner(context, "sale"),
                ),
                const SizedBox(width: 12),
                _buildActionButton(
                  context,
                  label: "Restock\n(Scan)",
                  icon: Icons.add_business,
                  color: Colors.blue.shade600,
                  onTap: () => _openScanner(context, "restock"),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 3. Menu List
            _buildMenuTile(Icons.inventory_2_outlined, "Inventory Management", "View & edit 142 products"),
            _buildMenuTile(Icons.people_outline, "Customer Directory", "Manage 48 customers"),
            _buildMenuTile(Icons.local_shipping_outlined, "Request Delivery", "Send items via Sendy/Bolt"),
            // _buildMenuTile(Icons.whatsapp, "WhatsApp Broadcast", "Notify customers of new stock"),
          ],
        ),
      ),
    );
  }

  // --- UI Components ---

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(color: Colors.grey, fontSize: 14)),
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, {required String label, required IconData icon, required Color color, required VoidCallback onTap}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 120,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 40),
              const SizedBox(height: 8),
              Text(label, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuTile(IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.green.shade700),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }

  void _openScanner(BuildContext context, String mode) {
    // We will build the scanner logic in the next step
    print("Opening scanner for: $mode");
  }
}