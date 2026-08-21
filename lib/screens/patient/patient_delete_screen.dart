import 'package:flutter/material.dart';

class PatientDeleteScreen extends StatelessWidget {
  final Map<String, dynamic> patient;

  const PatientDeleteScreen({
    super.key,
    required this.patient,
  });

  @override
  Widget build(BuildContext context) {
    final fullName =
        '${patient['firstName']} ${patient['lastName']}';

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Deactivate Patient',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 30),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.person_off_outlined,
                size: 60,
                color: Colors.orange,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Deactivate Patient?',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'Are you sure you want to deactivate $fullName?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'The patient record will be preserved, but the patient will no longer appear in the active patient list.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.08),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  _infoRow(
                    Icons.person_outline,
                    'Name',
                    fullName,
                  ),
                  _infoRow(
                    Icons.email_outlined,
                    'Email',
                    patient['email'] ?? 'N/A',
                  ),
                  _infoRow(
                    Icons.phone_outlined,
                    'Phone',
                    patient['phone'] ?? 'N/A',
                  ),
                ],
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.orange,
                ),
                onPressed: () {
                  _confirmDeactivation(context);
                },
                icon: const Icon(
                  Icons.person_off_outlined,
                ),
                label: const Text(
                  'Deactivate Patient',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Cancel'),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(
      IconData icon,
      String title,
      String value,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Icon(icon, size: 22),
          const SizedBox(width: 12),
          Text(
            '$title: ',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  void _confirmDeactivation(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Confirm Deactivation'),
          content: const Text(
            'The patient record will be preserved. Do you want to deactivate this patient?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.orange,
              ),
              onPressed: () {
                Navigator.pop(dialogContext);

                // ASP.NET API deactivation will be connected later.

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Patient deactivated successfully!',
                    ),
                  ),
                );

                Navigator.pop(context);
              },
              child: const Text('Deactivate'),
            ),
          ],
        );
      },
    );
  }
}