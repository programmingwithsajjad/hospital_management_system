import 'package:flutter/material.dart';

class DoctorCreateScreen extends StatefulWidget {
  final List<Map<String, dynamic>> doctors;

  const DoctorCreateScreen({
    super.key,
    required this.doctors,
  });

  @override
  State<DoctorCreateScreen> createState() =>
      _DoctorCreateScreenState();
}

class _DoctorCreateScreenState
    extends State<DoctorCreateScreen> {
  final _formKey =
  GlobalKey<FormState>();

  final firstNameController =
  TextEditingController();

  final lastNameController =
  TextEditingController();

  final emailController =
  TextEditingController();

  final phoneController =
  TextEditingController();

  final specialtyController =
  TextEditingController();

  final qualificationController =
  TextEditingController();

  final experienceController =
  TextEditingController();

  final consultationFeeController =
  TextEditingController();

  final bioController =
  TextEditingController();

  final consultingHoursController =
  TextEditingController();

  final availableDaysController =
  TextEditingController();

  bool isActive = true;

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    specialtyController.dispose();
    qualificationController.dispose();
    experienceController.dispose();
    consultationFeeController.dispose();
    bioController.dispose();
    consultingHoursController.dispose();
    availableDaysController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add Doctor',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Form(
        key: _formKey,

        child: ListView(
          padding:
          const EdgeInsets.all(20),

          children: [
            const Text(
              'Personal Information',

              style: TextStyle(
                fontSize: 20,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            _field(
              controller:
              firstNameController,
              label: 'First Name',
              icon:
              Icons.person_outline,
              required: true,
            ),

            _field(
              controller:
              lastNameController,
              label: 'Last Name',
              icon:
              Icons.person_outline,
              required: true,
            ),

            _field(
              controller:
              emailController,
              label: 'Email',
              icon:
              Icons.email_outlined,
              keyboardType:
              TextInputType.emailAddress,
              required: true,
            ),

            _field(
              controller:
              phoneController,
              label: 'Phone',
              icon:
              Icons.phone_outlined,
              keyboardType:
              TextInputType.phone,
              required: true,
            ),

            const SizedBox(height: 20),

            const Text(
              'Professional Information',

              style: TextStyle(
                fontSize: 20,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            _field(
              controller:
              specialtyController,
              label: 'Specialty',
              icon: Icons
                  .medical_services_outlined,
              required: true,
            ),

            _field(
              controller:
              qualificationController,
              label: 'Qualification',
              icon:
              Icons.school_outlined,
            ),

            _field(
              controller:
              experienceController,
              label:
              'Years of Experience',
              icon: Icons
                  .work_history_outlined,
              keyboardType:
              TextInputType.number,
            ),

            _field(
              controller:
              consultationFeeController,
              label:
              'Consultation Fee',
              icon:
              Icons.payments_outlined,
              keyboardType:
              const TextInputType
                  .numberWithOptions(
                decimal: true,
              ),
            ),

            _field(
              controller: bioController,
              label: 'Bio',
              icon: Icons
                  .description_outlined,
              maxLines: 4,
            ),

            const SizedBox(height: 20),

            const Text(
              'Availability',

              style: TextStyle(
                fontSize: 20,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            _field(
              controller:
              consultingHoursController,
              label:
              'Consulting Hours',
              icon: Icons
                  .access_time_outlined,
            ),

            _field(
              controller:
              availableDaysController,
              label:
              'Available Days',
              icon: Icons
                  .calendar_month_outlined,
            ),

            SwitchListTile(
              contentPadding:
              EdgeInsets.zero,

              title: const Text(
                'Active Doctor',

                style: TextStyle(
                  fontWeight:
                  FontWeight.w600,
                ),
              ),

              subtitle: const Text(
                'Doctor can be assigned to patients and appointments',
              ),

              value: isActive,

              onChanged: (value) {
                setState(() {
                  isActive = value;
                });
              },
            ),

            const SizedBox(height: 25),

            SizedBox(
              height: 52,

              child: FilledButton.icon(
                onPressed: _createDoctor,

                icon: const Icon(
                  Icons.save_outlined,
                ),

                label: const Text(
                  'Create Doctor',
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field({
    required TextEditingController
    controller,
    required String label,
    required IconData icon,
    bool required = false,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return Padding(
      padding:
      const EdgeInsets.only(
        bottom: 14,
      ),

      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,

        validator: required
            ? (value) {
          if (value == null ||
              value.trim().isEmpty) {
            return '$label is required';
          }

          return null;
        }
            : null,

        decoration:
        InputDecoration(
          labelText: label,
          prefixIcon:
          Icon(icon),

          border:
          OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  void _createDoctor() {
    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    final nextId = widget.doctors
        .map(
          (doctor) =>
      doctor['id'] as int,
    )
        .fold(
      0,
          (a, b) =>
      a > b ? a : b,
    ) +
        1;

    final doctor = {
      'id': nextId,

      'firstName':
      firstNameController.text.trim(),

      'lastName':
      lastNameController.text.trim(),

      'email':
      emailController.text.trim(),

      'phone':
      phoneController.text.trim(),

      'specialty':
      specialtyController.text.trim(),

      'qualification':
      qualificationController.text.trim(),

      'yearsOfExperience':
      int.tryParse(
        experienceController.text
            .trim(),
      ),

      'consultationFee':
      double.tryParse(
        consultationFeeController
            .text
            .trim(),
      ) ??
          0.0,

      'bio':
      bioController.text.trim(),

      'consultingHours':
      consultingHoursController
          .text
          .trim(),

      'availableDays':
      availableDaysController
          .text
          .trim(),

      'isActive': isActive,
    };

    widget.doctors.add(doctor);

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Doctor created successfully!',
        ),
      ),
    );

    Navigator.pop(context);
  }
}