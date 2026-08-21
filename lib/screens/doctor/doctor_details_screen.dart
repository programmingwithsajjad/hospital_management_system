import 'package:flutter/material.dart';
import 'doctor_edit_screen.dart';
import 'doctor_delete_screen.dart';

class DoctorDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> doctor;
  final List<Map<String, dynamic>> doctors;

  const DoctorDetailsScreen({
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

    final bool isActive =
        doctor['isActive'] == true;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Doctor Details',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            icon: const Icon(
              Icons.edit_outlined,
            ),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      DoctorEditScreen(
                        doctor: doctor,
                      ),
                ),
              );

              // Screen will refresh when returning.
              (context as Element)
                  .markNeedsBuild();
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            CircleAvatar(
              radius: 48,

              child: Text(
                _getInitial(firstName),

                style: const TextStyle(
                  fontSize: 34,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 14),

            Text(
              'Dr. $fullName',

              style: const TextStyle(
                fontSize: 24,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              doctor['specialty']
                  ?.toString() ??
                  'N/A',

              style: TextStyle(
                fontSize: 16,
                color:
                Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              padding:
              const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 7,
              ),

              decoration: BoxDecoration(
                color: isActive
                    ? Colors.green
                    .withOpacity(0.12)
                    : Colors.red
                    .withOpacity(0.12),

                borderRadius:
                BorderRadius.circular(20),
              ),

              child: Text(
                isActive
                    ? 'Active Doctor'
                    : 'Inactive Doctor',

                style: TextStyle(
                  color: isActive
                      ? Colors.green
                      : Colors.red,
                  fontWeight:
                  FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 30),

            _sectionTitle(
              'Professional Information',
            ),

            _infoCard(
              icon:
              Icons.medical_services_outlined,
              title: 'Specialty',
              value:
              doctor['specialty']
                  ?.toString() ??
                  'N/A',
            ),

            _infoCard(
              icon:
              Icons.school_outlined,
              title: 'Qualification',
              value:
              doctor['qualification']
                  ?.toString() ??
                  'N/A',
            ),

            _infoCard(
              icon:
              Icons.work_history_outlined,
              title: 'Years of Experience',
              value:
              '${doctor['yearsOfExperience'] ?? 0} years',
            ),

            _infoCard(
              icon:
              Icons.payments_outlined,
              title: 'Consultation Fee',
              value:
              '৳${doctor['consultationFee'] ?? 0}',
            ),

            const SizedBox(height: 20),

            _sectionTitle(
              'Contact Information',
            ),

            _infoCard(
              icon: Icons.email_outlined,
              title: 'Email',
              value:
              doctor['email']
                  ?.toString() ??
                  'N/A',
            ),

            _infoCard(
              icon: Icons.phone_outlined,
              title: 'Phone',
              value:
              doctor['phone']
                  ?.toString() ??
                  'N/A',
            ),

            const SizedBox(height: 20),

            _sectionTitle(
              'Availability',
            ),

            _infoCard(
              icon:
              Icons.access_time_outlined,
              title: 'Consulting Hours',
              value:
              doctor['consultingHours']
                  ?.toString() ??
                  'N/A',
            ),

            _infoCard(
              icon:
              Icons.calendar_month_outlined,
              title: 'Available Days',
              value:
              doctor['availableDays']
                  ?.toString() ??
                  'N/A',
            ),

            const SizedBox(height: 30),

            Row(
              children: [
                Expanded(
                  child:
                  OutlinedButton.icon(
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) =>
                              DoctorEditScreen(
                                doctor: doctor,
                              ),
                        ),
                      );
                    },

                    icon: const Icon(
                      Icons.edit,
                    ),

                    label: const Text(
                      'Edit',
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child:
                  FilledButton.icon(
                    style:
                    FilledButton.styleFrom(
                      backgroundColor:
                      Colors.red,
                    ),

                    onPressed: () {
                      _showDeleteDialog(
                        context,
                      );
                    },

                    icon: const Icon(
                      Icons.delete_outline,
                    ),

                    label: const Text(
                      'Delete',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(
      String title,
      ) {
    return Align(
      alignment: Alignment.centerLeft,

      child: Padding(
        padding:
        const EdgeInsets.only(
          bottom: 10,
        ),

        child: Text(
          title,

          style: const TextStyle(
            fontSize: 18,
            fontWeight:
            FontWeight.bold,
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

      margin:
      const EdgeInsets.only(
        bottom: 10,
      ),

      padding:
      const EdgeInsets.all(15),

      decoration: BoxDecoration(
        borderRadius:
        BorderRadius.circular(16),
        color:
        Colors.grey.withOpacity(0.08),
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
                    color:
                    Colors.grey.shade600,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  value,

                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight:
                    FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getInitial(String name) {
    if (name.trim().isEmpty) {
      return '?';
    }

    return name
        .trim()
        .substring(0, 1)
        .toUpperCase();
  }

  void _showDeleteDialog(
      BuildContext context,
      ) {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          title:
          const Text('Delete Doctor?'),

          content: const Text(
            'Are you sure you want to delete this doctor?',
          ),

          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(context),

              child:
              const Text('Cancel'),
            ),

            FilledButton(
              style:
              FilledButton.styleFrom(
                backgroundColor:
                Colors.red,
              ),

              onPressed: () {
                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DoctorDeleteScreen(
                          doctor: doctor,
                          doctors: doctors,
                        ),
                  ),
                );
              },

              child:
              const Text('Delete'),
            ),
          ],
        );
      },
    );
  }
}