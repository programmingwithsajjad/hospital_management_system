import 'package:flutter/material.dart';
import 'patient_edit_screen.dart';
import 'patient_delete_screen.dart';

class PatientDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> patient;

  const PatientDetailsScreen({
    super.key,
    required this.patient,
  });

  @override
  Widget build(BuildContext context) {
    final fullName =
        '${patient['firstName']} ${patient['lastName']}';

    final bool isActive = patient['isActive'] ?? true;

    final age = _calculateAge(
      patient['dateOfBirth'],
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Patient Details',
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
            // Profile
            CircleAvatar(
              radius: 48,
              child: Text(
                patient['firstName'][0],
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 14),

            Text(
              fullName,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 7,
              ),
              decoration: BoxDecoration(
                color: isActive
                    ? Colors.green.withOpacity(0.12)
                    : Colors.red.withOpacity(0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                isActive
                    ? 'Active Patient'
                    : 'Inactive Patient',
                style: TextStyle(
                  color: isActive
                      ? Colors.green
                      : Colors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 30),

            _sectionTitle('Personal Information'),

            _infoCard(
              icon: Icons.badge_outlined,
              title: 'Patient ID',
              value: '${patient['id']}',
            ),

            _infoCard(
              icon: Icons.cake_outlined,
              title: 'Date of Birth',
              value: patient['dateOfBirth'] ?? 'N/A',
            ),

            _infoCard(
              icon: Icons.person_outline,
              title: 'Age / Gender',
              value: '$age years • ${patient['gender']}',
            ),

            _infoCard(
              icon: Icons.bloodtype_outlined,
              title: 'Blood Type',
              value: patient['bloodType'] ?? 'N/A',
            ),

            const SizedBox(height: 20),

            _sectionTitle('Contact Information'),

            _infoCard(
              icon: Icons.email_outlined,
              title: 'Email',
              value: patient['email'] ?? 'N/A',
            ),

            _infoCard(
              icon: Icons.phone_outlined,
              title: 'Phone',
              value: patient['phone'] ?? 'N/A',
            ),

            _infoCard(
              icon: Icons.location_on_outlined,
              title: 'Address',
              value: patient['address'] ?? 'Not provided',
            ),

            const SizedBox(height: 20),

            _sectionTitle('Medical Information'),

            _infoCard(
              icon: Icons.medical_information_outlined,
              title: 'Medical History',
              value: patient['medicalHistory'] ??
                  'None',
            ),

            _infoCard(
              icon: Icons.warning_amber_outlined,
              title: 'Allergies',
              value: patient['allergies'] ??
                  'None',
            ),

            _infoCard(
              icon: Icons.medication_outlined,
              title: 'Current Medications',
              value: patient['currentMedications'] ??
                  'None',
            ),

            const SizedBox(height: 20),

            _sectionTitle('Assigned Doctor'),

            _infoCard(
              icon: Icons.medical_services_outlined,
              title: 'Doctor',
              value: patient['assignedDoctor'] ??
                  'Not assigned',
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
                      _openDeleteScreen(context);
                    },
                    icon: const Icon(
                      Icons.person_off_outlined,
                    ),
                    label: const Text('Deactivate'),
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

  int _calculateAge(String dateString) {
    final birthDate = DateTime.parse(dateString);
    final today = DateTime.now();

    int age = today.year - birthDate.year;

    if (today.month < birthDate.month ||
        (today.month == birthDate.month &&
            today.day < birthDate.day)) {
      age--;
    }

    return age;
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

  void _openEditScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PatientEditScreen(
          patient: patient,
        ),
      ),
    );
  }

  void _openDeleteScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PatientDeleteScreen(
          patient: patient,
        ),
      ),
    );
  }
}