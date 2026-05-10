import 'package:flutter/material.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black54, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Checkout', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Shipping Address
                  _buildSectionCard(
                    title: 'Shipping Address',
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('John Doe', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              const SizedBox(height: 4),
                              Text('123 Main Street, New York, NY 10001', style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
                            ],
                          ),
                        ),
                        TextButton(onPressed: () {}, child: const Text('Change', style: TextStyle(color: Color(0xFF0DB2B2)))),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Payment Method
                  _buildSectionCard(
                    title: 'Payment Method',
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.credit_card, color: Color(0xFF0DB2B2)),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text('Visa ending **** 4523', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15)),
                        ),
                        TextButton(onPressed: () {}, child: const Text('Change', style: TextStyle(color: Color(0xFF0DB2B2)))),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Order Summary
                  _buildSectionCard(
                    title: 'Order Summary',
                    child: Column(
                      children: [
                        _summaryRow('New Year Special Shoe (x4)', '\$400.00'),
                        const Divider(height: 24),
                        _summaryRow('Subtotal', '\$400.00'),
                        _summaryRow('Shipping', '\$10.00'),
                        _summaryRow('Tax', '\$20.00'),
                        const Divider(height: 24),
                        _summaryRow('Total', '\$430.00', isBold: true, color: const Color(0xFF0DB2B2)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Place Order Button
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -2))],
            ),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // Show success dialog
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text("Success!", style: TextStyle(color: Color(0xFF0DB2B2))),
                      content: const Text("Your order has been placed successfully."),
                      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK"))],
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0DB2B2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Place Order', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool isBold = false, Color color = Colors.black87}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(child: Text(label, style: TextStyle(color: Colors.grey.shade600, fontWeight: isBold ? FontWeight.bold : FontWeight.normal))),
          Text(value, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.w500, color: color, fontSize: isBold ? 16 : 14)),
        ],
      ),
    );
  }
}