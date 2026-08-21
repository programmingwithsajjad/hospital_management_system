import 'package:flutter/material.dart';

class PatientCreateScreen extends StatefulWidget {
  const PatientCreateScreen({super.key});

  @override
  State<PatientCreateScreen> createState() => _PatientCreateScreenState();
}

class _PatientCreateScreenState extends State<PatientCreateScreen> {
  final _formKey = GlobalKey<FormState>();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final medicalHistoryController = TextEditingController();
  final emergencyContactController = TextEditingController();
  final emergencyPhoneController = TextEditingController();
  final allergiesController = TextEditingController();
  final medicationsController = TextEditingController();
  final insuranceProviderController = TextEditingController();
  final insurancePolicyController = TextEditingController();

  DateTime? dateOfBirth;
  String? gender;
  String? bloodType;
  int? assignedDoctorId;

  // Temporary doctor data.
  // Later this will come from your ASP.NET backend.
  final List<Map<String, dynamic>> doctors = [
    {
      'id': 1,
      'name': 'Dr. John Smith',
      'specialty': 'Cardiology',
    },
    {
      'id': 2,
      'name': 'Dr. Sarah Khan',
      'specialty': 'Neurology',
    },
    {
      'id': 3,
      'name': 'Dr. David Rahman',
      'specialty': 'Orthopedics',
    },
  ];

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    medicalHistoryController.dispose();
    emergencyContactController.dispose();
    emergencyPhoneController.dispose();
    allergiesController.dispose();
    medicationsController.dispose();
    insuranceProviderController.dispose();
    insurancePolicyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Create Patient',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _sectionTitle('Personal Information'),

            _field(
              controller: firstNameController,
              label: 'First Name',
              icon: Icons.person_outline,
              required: true,
            ),

            _field(
              controller: lastNameController,
              label: 'Last Name',
              icon: Icons.person_outline,
              required: true,
            ),

            _field(
              controller: emailController,
              label: 'Email',
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              required: true,
            ),

            _field(
              controller: phoneController,
              label: 'Phone',
              icon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
              required: true,
            ),

            _dateField(),

            DropdownButtonFormField<String>(
              value: gender,
              decoration: InputDecoration(
                labelText: 'Gender',
                prefixIcon: const Icon(Icons.wc_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Male',
                  child: Text('Male'),
                ),
                DropdownMenuItem(
                  value: 'Female',
                  child: Text('Female'),
                ),
                DropdownMenuItem(
                  value: 'Other',
                  child: Text('Other'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  gender = value;
                });
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Gender is required';
                }
                return null;
              },
            ),

            const SizedBox(height: 14),

            DropdownButtonFormField<String>(
              value: bloodType,
              decoration: InputDecoration(
                labelText: 'Blood Type',
                prefixIcon: const Icon(Icons.bloodtype_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              items: const [
                DropdownMenuItem(value: 'A+', child: Text('A+')),
                DropdownMenuItem(value: 'A-', child: Text('A-')),
                DropdownMenuItem(value: 'B+', child: Text('B+')),
                DropdownMenuItem(value: 'B-', child: Text('B-')),
                DropdownMenuItem(value: 'AB+', child: Text('AB+')),
                DropdownMenuItem(value: 'AB-', child: Text('AB-')),
                DropdownMenuItem(value: 'O+', child: Text('O+')),
                DropdownMenuItem(value: 'O-', child: Text('O-')),
              ],
              onChanged: (value) {
                setState(() {
                  bloodType = value;
                });
              },
            ),

            _field(
              controller: addressController,
              label: 'Address',
              icon: Icons.location_on_outlined,
              maxLines: 3,
            ),

            const SizedBox(height: 20),

            _sectionTitle('Emergency Contact'),

            _field(
              controller: emergencyContactController,
              label: 'Emergency Contact Name',
              icon: Icons.contact_emergency_outlined,
            ),

            _field(
              controller: emergencyPhoneController,
              label: 'Emergency Phone',
              icon: Icons.phone_in_talk_outlined,
              keyboardType: TextInputType.phone,
            ),

            const SizedBox(height: 20),

            _sectionTitle('Medical Information'),

            _field(
              controller: medicalHistoryController,
              label: 'Medical History',
              icon: Icons.medical_information_outlined,
              maxLines: 4,
            ),

            _field(
              controller: allergiesController,
              label: 'Allergies',
              icon: Icons.warning_amber_outlined,
              maxLines: 3,
            ),

            _field(
              controller: medicationsController,
              label: 'Current Medications',
              icon: Icons.medication_outlined,
              maxLines: 3,
            ),

            const SizedBox(height: 20),

            _sectionTitle('Assigned Doctor'),

            DropdownButtonFormField<int>(
              value: assignedDoctorId,
              decoration: InputDecoration(
                labelText: 'Doctor',
                prefixIcon: const Icon(
                  Icons.medical_services_outlined,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              items: doctors.map((doctor) {
                return DropdownMenuItem<int>(
                  value: doctor['id'],
                  child: Text(
                    '${doctor['name']} • ${doctor['specialty']}',
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  assignedDoctorId = value;
                });
              },
            ),

            const SizedBox(height: 20),

            _sectionTitle('Insurance'),

            _field(
              controller: insuranceProviderController,
              label: 'Insurance Provider',
              icon: Icons.health_and_safety_outlined,
            ),

            _field(
              controller: insurancePolicyController,
              label: 'Insurance Policy Number',
              icon: Icons.card_membership_outlined,
            ),

            const SizedBox(height: 25),

            SizedBox(
              height: 52,
              child: FilledButton.icon(
                onPressed: _createPatient,
                icon: const Icon(Icons.person_add_outlined),
                label: const Text(
                  'Create Patient',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool required = false,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        validator: required
            ? (value) {
          if (value == null || value.trim().isEmpty) {
            return '$label is required';
          }
          return null;
        }
            : null,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  Widget _dateField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        onTap: _selectDate,
        borderRadius: BorderRadius.circular(14),
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: 'Date of Birth',
            prefixIcon: const Icon(Icons.cake_outlined),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: Text(
            dateOfBirth == null
                ? 'Select Date of Birth'
                : '${dateOfBirth!.day.toString().padLeft(2, '0')}/'
                '${dateOfBirth!.month.toString().padLeft(2, '0')}/'
                '${dateOfBirth!.year}',
          ),
        ),
      ),
    );
  }

  Future<void> _selectDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(
        const Duration(days: 365 * 25),
      ),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (selected != null) {
      setState(() {
        dateOfBirth = selected;
      });
    }
  }

  void _createPatient() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (dateOfBirth == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select Date of Birth'),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Patient form is valid!'),
      ),
    );

    // ASP.NET API connection will be added later.
  }
}