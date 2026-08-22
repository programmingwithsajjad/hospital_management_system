import 'package:flutter/material.dart';

class DoctorEditScreen extends StatefulWidget {
  final Map<String, dynamic> doctor;

  const DoctorEditScreen({
    super.key,
    required this.doctor,
  });

  @override
  State<DoctorEditScreen> createState() =>
      _DoctorEditScreenState();
}

class _DoctorEditScreenState
    extends State<DoctorEditScreen> {
  final _formKey =
  GlobalKey<FormState>();

  late final TextEditingController
  firstNameController;

  late final TextEditingController
  lastNameController;

  late final TextEditingController
  emailController;

  late final TextEditingController
  phoneController;

  late final TextEditingController
  specialtyController;

  late final TextEditingController
  qualificationController;

  late final TextEditingController
  experienceController;

  late final TextEditingController
  consultationFeeController;

  late final TextEditingController
  bioController;

  late final TextEditingController
  consultingHoursController;

  late final TextEditingController
  availableDaysController;

  late bool isActive;

  @override
  void initState() {
    super.initState();

    final doctor = widget.doctor;

    firstNameController =
        TextEditingController(
          text:
          doctor['firstName']?.toString() ??
              '',
        );

    lastNameController =
        TextEditingController(
          text:
          doctor['lastName']?.toString() ??
              '',
        );

    emailController =
        TextEditingController(
          text:
          doctor['email']?.toString() ??
              '',
        );

    phoneController =
        TextEditingController(
          text:
          doctor['phone']?.toString() ??
              '',
        );

    specialtyController =
        TextEditingController(
          text:
          doctor['specialty']?.toString() ??
              '',
        );

    qualificationController =
        TextEditingController(
          text:
          doctor['qualification']
              ?.toString() ??
              '',
        );

    experienceController =
        TextEditingController(
          text:
          doctor['yearsOfExperience']
              ?.toString() ??
              '',
        );

    consultationFeeController =
        TextEditingController(
          text:
          doctor['consultationFee']
              ?.toString() ??
              '',
        );

    bioController =
        TextEditingController(
          text:
          doctor['bio']?.toString() ??
              '',
        );

    consultingHoursController =
        TextEditingController(
          text:
          doctor['consultingHours']
              ?.toString() ??
              '',
        );

    availableDaysController =
        TextEditingController(
          text:
          doctor['availableDays']
              ?.toString() ??
              '',
        );

    isActive =
        doctor['isActive'] ?? true;
  }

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
          'Edit Doctor',
          style: TextStyle(
            fontWeight:
            FontWeight.bold,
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
              required: true,
            ),

            _field(
              controller:
              phoneController,
              label: 'Phone',
              icon:
              Icons.phone_outlined,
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
                onPressed: _saveDoctor,

                icon: const Icon(
                  Icons.save_outlined,
                ),

                label: const Text(
                  'Save Changes',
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

  void _saveDoctor() {
    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    widget.doctor['firstName'] =
        firstNameController.text.trim();

    widget.doctor['lastName'] =
        lastNameController.text.trim();

    widget.doctor['email'] =
        emailController.text.trim();

    widget.doctor['phone'] =
        phoneController.text.trim();

    widget.doctor['specialty'] =
        specialtyController.text.trim();

    widget.doctor['qualification'] =
        qualificationController.text.trim();

    widget.doctor['yearsOfExperience'] =
        int.tryParse(
          experienceController.text.trim(),
        );

    widget.doctor['consultationFee'] =
        double.tryParse(
          consultationFeeController
              .text
              .trim(),
        ) ??
            0.0;

    widget.doctor['bio'] =
        bioController.text.trim();

    widget.doctor['consultingHours'] =
        consultingHoursController
            .text
            .trim();

    widget.doctor['availableDays'] =
        availableDaysController
            .text
            .trim();

    widget.doctor['isActive'] =
        isActive;

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Doctor information updated successfully!',
        ),
      ),
    );

    Navigator.pop(context);
  }
}