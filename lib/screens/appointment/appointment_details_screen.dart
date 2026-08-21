import 'package:flutter/material.dart';
import 'appointment_edit_screen.dart';

class AppointmentDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> appointment;

  const AppointmentDetailsScreen({
    super.key,
    required this.appointment,
  });

  @override
  Widget build(BuildContext context) {
    final status = appointment['status']?.toString() ?? 'Scheduled';

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Appointment Details',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {
              _openEditScreen(context);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                color: Colors.orange.withOpacity(0.10),
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 35,
                    child: Icon(
                      Icons.calendar_month,
                      size: 35,
                    ),
                  ),

                  const SizedBox(height: 14),

                  Text(
                    appointment['patientName'] ?? 'Patient',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    appointment['doctorName'] ?? 'Doctor',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey.shade600,
                    ),
                  ),

                  const SizedBox(height: 12),

                  _statusBadge(status),
                ],
              ),
            ),

            const SizedBox(height: 25),

            _sectionTitle('Appointment Information'),

            _infoCard(
              icon: Icons.calendar_today_outlined,
              title: 'Appointment Date',
              value: _formatDate(
                appointment['appointmentDate'],
              ),
            ),

            _infoCard(
              icon: Icons.access_time_outlined,
              title: 'Appointment Time',
              value: appointment['appointmentTime'] ?? 'N/A',
            ),

            _infoCard(
              icon: Icons.person_outline,
              title: 'Patient',
              value: appointment['patientName'] ?? 'N/A',
            ),

            _infoCard(
              icon: Icons.medical_services_outlined,
              title: 'Doctor',
              value: appointment['doctorName'] ?? 'N/A',
            ),

            _infoCard(
              icon: Icons.category_outlined,
              title: 'Specialty',
              value: appointment['specialty'] ?? 'N/A',
            ),

            const SizedBox(height: 20),

            _sectionTitle('Reason & Notes'),

            _infoCard(
              icon: Icons.medical_information_outlined,
              title: 'Reason',
              value: appointment['reason'] ?? 'N/A',
            ),

            _infoCard(
              icon: Icons.notes_outlined,
              title: 'Notes',
              value: appointment['notes']?.toString().isEmpty == true
                  ? 'No notes'
                  : appointment['notes'] ?? 'No notes',
            ),

            const SizedBox(height: 30),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      _openEditScreen(context);
                    },
                    icon: const Icon(Icons.edit),
                    label: const Text('Edit'),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    onPressed: () {
                      _showCancelDialog(context);
                    },
                    icon: const Icon(Icons.cancel_outlined),
                    label: const Text('Cancel'),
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

  Widget _statusBadge(String status) {
    Color color;

    switch (status) {
      case 'Completed':
        color = Colors.green;
        break;
      case 'Cancelled':
        color = Colors.red;
        break;
      default:
        color = Colors.orange;
    }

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

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.grey.withOpacity(0.08),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 22,
            child: Icon(icon, size: 21),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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

  void _openEditScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AppointmentEditScreen(
          appointment: appointment,
        ),
      ),
    );
  }

  void _showCancelDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Cancel Appointment?'),
          content: const Text(
            'Are you sure you want to cancel this appointment?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Keep Appointment'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () {
                Navigator.pop(dialogContext);

                // Backend/API cancellation will be connected later.

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Appointment cancelled successfully!',
                    ),
                  ),
                );

                Navigator.pop(context);
              },
              child: const Text('Cancel Appointment'),
            ),
          ],
        );
      },
    );
  }
}