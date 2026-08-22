import 'package:flutter/material.dart';
import 'billing_edit_screen.dart';
import 'billing_delete_screen.dart';

class BillingDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> bill;

  const BillingDetailsScreen({
    super.key,
    required this.bill,
  });

  @override
  Widget build(BuildContext context) {
    final paymentStatus =
        bill['paymentStatus']?.toString() ?? 'Unpaid';

    final isPaid = paymentStatus == 'Paid';

    final consultation =
    (bill['consultationFee'] ?? 0).toDouble();

    final medication =
    (bill['medicationCost'] ?? 0).toDouble();

    final lab =
    (bill['labCharges'] ?? 0).toDouble();

    final other =
    (bill['otherCharges'] ?? 0).toDouble();

    final total =
        consultation + medication + lab + other;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Billing Details',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // =========================
            // BILL HEADER
            // =========================

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                color: Colors.purple.withOpacity(0.10),
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 35,
                    child: Icon(
                      Icons.receipt_long,
                      size: 35,
                    ),
                  ),

                  const SizedBox(height: 14),

                  Text(
                    'Bill #${bill['id']}',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    bill['patientName'] ?? 'Patient',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade600,
                    ),
                  ),

                  const SizedBox(height: 12),

                  _paymentBadge(
                    paymentStatus,
                    isPaid,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // =========================
            // BILL INFORMATION
            // =========================

            _sectionTitle('Bill Information'),

            _infoCard(
              icon: Icons.person_outline,
              title: 'Patient',
              value: bill['patientName'] ?? 'N/A',
            ),

            _infoCard(
              icon: Icons.calendar_today_outlined,
              title: 'Billing Date',
              value: _formatDate(
                bill['billingDate'],
              ),
            ),

            _infoCard(
              icon: Icons.event_outlined,
              title: 'Due Date',
              value: bill['dueDate'] == null
                  ? 'N/A'
                  : _formatDate(
                bill['dueDate'],
              ),
            ),

            _infoCard(
              icon: Icons.calendar_month_outlined,
              title: 'Appointment',
              value: bill['appointmentId'] == null
                  ? 'Not linked'
                  : '#${bill['appointmentId']}',
            ),

            const SizedBox(height: 20),

            // =========================
            // CHARGE BREAKDOWN
            // =========================

            _sectionTitle('Charge Breakdown'),

            _chargeRow(
              'Consultation Fee',
              consultation,
            ),

            _chargeRow(
              'Medication Cost',
              medication,
            ),

            _chargeRow(
              'Lab Charges',
              lab,
            ),

            _chargeRow(
              'Other Charges',
              other,
            ),

            const Divider(height: 30),

            Row(
              children: [
                const Text(
                  'Total Amount',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                Text(
                  '৳${total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // =========================
            // STATUS
            // =========================

            _infoCard(
              icon: Icons.payment_outlined,
              title: 'Payment Status',
              value: paymentStatus,
            ),

            _infoCard(
              icon: Icons.info_outline,
              title: 'Billing Status',
              value: bill['status'] ?? 'Pending',
            ),

            const SizedBox(height: 20),

            // =========================
            // DESCRIPTION
            // =========================

            _sectionTitle('Description'),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.grey.withOpacity(0.08),
              ),
              child: Text(
                bill['description']?.toString().isEmpty == true
                    ? 'No description'
                    : bill['description'] ??
                    'No description',
                style: const TextStyle(
                  fontSize: 15,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // =========================
            // EDIT + DELETE
            // =========================

            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      _openEditScreen(context);
                    },
                    icon: const Icon(
                      Icons.edit_outlined,
                    ),
                    label: const Text('Edit'),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(
                        color: Colors.red,
                      ),
                    ),
                    onPressed: () {
                      _openDeleteScreen(context);
                    },
                    icon: const Icon(
                      Icons.delete_outline,
                    ),
                    label: const Text('Delete'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // =========================
  // SECTION TITLE
  // =========================

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(
          bottom: 12,
        ),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // =========================
  // INFORMATION CARD
  // =========================

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: 10,
      ),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.grey.withOpacity(0.08),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            child: Icon(
              icon,
              size: 21,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // CHARGE ROW
  // =========================

  Widget _chargeRow(
      String title,
      double amount,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 9,
      ),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
            ),
          ),

          const Spacer(),

          Text(
            '৳${amount.toStringAsFixed(2)}',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // PAYMENT BADGE
  // =========================

  Widget _paymentBadge(
      String status,
      bool isPaid,
      ) {
    final color =
    isPaid ? Colors.green : Colors.orange;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // =========================
  // DATE FORMAT
  // =========================

  String _formatDate(String? date) {
    if (date == null || date.isEmpty) {
      return 'N/A';
    }

    final parsed = DateTime.tryParse(date);

    if (parsed == null) {
      return date;
    }

    return '${parsed.day.toString().padLeft(2, '0')}/'
        '${parsed.month.toString().padLeft(2, '0')}/'
        '${parsed.year}';
  }

  // =========================
  // EDIT SCREEN
  // =========================

  void _openEditScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BillingEditScreen(
          bill: bill,
        ),
      ),
    );
  }

  // =========================
  // DELETE SCREEN
  // =========================

  void _openDeleteScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BillingDeleteScreen(
          bill: bill,
        ),
      ),
    );
  }
}