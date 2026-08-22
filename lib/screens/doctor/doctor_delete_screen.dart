import 'package:flutter/material.dart';

class DoctorDeleteScreen extends StatelessWidget {
  final Map<String, dynamic> doctor;
  final List<Map<String, dynamic>> doctors;

  const DoctorDeleteScreen({
    super.key,
    required this.doctor,
    required this.doctors,
  });

  @override
  Widget build(BuildContext context) {
    final firstName =
        doctor['firstName']?.toString() ?? '';

    final lastName =
        doctor['lastName']?.toString() ?? '';

    final fullName =
    '$firstName $lastName'.trim();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Delete Doctor',
          style: TextStyle(
            fontWeight:
            FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [
            CircleAvatar(
              radius: 45,

              backgroundColor:
              Colors.red
                  .withOpacity(0.1),

              child: const Icon(
                Icons.delete_outline,
                size: 45,
                color: Colors.red,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Delete Doctor?',
              style: TextStyle(
                fontSize: 24,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'Are you sure you want to delete Dr. $fullName?',
              textAlign:
              TextAlign.center,

              style: TextStyle(
                fontSize: 16,
                color:
                Colors.grey.shade700,
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 52,

              child: FilledButton(
                style:
                FilledButton.styleFrom(
                  backgroundColor:
                  Colors.red,
                ),

                onPressed: () {
                  doctors.remove(doctor);

                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Doctor deleted successfully!',
                      ),
                    ),
                  );

                  Navigator.pop(
                    context,
                  );

                  Navigator.pop(
                    context,
                  );
                },

                child: const Text(
                  'Delete Doctor',
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 52,

              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(
                    context,
                  );
                },

                child: const Text(
                  'Cancel',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}