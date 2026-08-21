import 'package:flutter/material.dart';

class BillingDeleteScreen extends StatelessWidget {
  final Map<String, dynamic> bill;

  const BillingDeleteScreen({
    super.key,
    required this.bill,
  });

  @override
  Widget build(BuildContext context) {
    final patientName =
        bill['patientName']?.toString() ?? 'Patient';

    final amount =
    (bill['amount'] ?? 0).toDouble();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Delete Bill',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 30),

            // Warning icon
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.red.withOpacity(0.10),
              ),
              child: const Icon(
                Icons.delete_outline,
                size: 50,
                color: Colors.red,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Delete this bill?',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Are you sure you want to delete this bill?\n'
                  'This action cannot be undone.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 30),

            // Bill information
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: Colors.grey.withOpacity(0.08),
              ),
              child: Column(
                children: [
                  _infoRow(
                    'Bill ID',
                    '#${bill['id']}',
                  ),

                  _infoRow(
                    'Patient',
                    patientName,
                  ),

                  _infoRow(
                    'Amount',
                    '৳${amount.toStringAsFixed(2)}',
                  ),

                  _infoRow(
                    'Payment Status',
                    bill['paymentStatus']?.toString() ??
                        'Unpaid',
                  ),
                ],
              ),
            ),

            const Spacer(),

            // Delete button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                onPressed: () {
                  _deleteBill(context);
                },
                icon: const Icon(
                  Icons.delete_outline,
                ),
                label: const Text(
                  'Delete Bill',
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Cancel button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  'Cancel',
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(
      String title,
      String value,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 8,
      ),
      child: Row(
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.grey.shade600,
            ),
          ),

          const Spacer(),

          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _deleteBill(BuildContext context) {
    // API connection will be added later.
    // This will call your ASP.NET Billing delete endpoint.

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Bill deleted successfully!',
        ),
      ),
    );

    Navigator.pop(context);
  }
}