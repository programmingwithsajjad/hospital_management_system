import 'package:flutter/material.dart';

class AppointmentCreateScreen extends StatefulWidget {
  const AppointmentCreateScreen({super.key});

  @override
  State<AppointmentCreateScreen> createState() =>
      _AppointmentCreateScreenState();
}

class _AppointmentCreateScreenState
    extends State<AppointmentCreateScreen> {
  final _formKey = GlobalKey<FormState>();

  final reasonController = TextEditingController();
  final notesController = TextEditingController();

  DateTime? appointmentDate;
  TimeOfDay? appointmentTime;

  int? selectedPatientId;
  int? selectedDoctorId;

  // Temporary data.
  // Later these will come from your ASP.NET backend.
  final List<Map<String, dynamic>> patients = [
    {
      'id': 1,
      'name': 'Rahim Ahmed',
    },
    {
      'id': 2,
      'name': 'Nusrat Jahan',
    },
    {
      'id': 3,
      'name': 'Karim Hasan',
    },
  ];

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
    reasonController.dispose();
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'New Appointment',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _sectionTitle('Appointment Information'),

            // Patient
            DropdownButtonFormField<int>(
              value: selectedPatientId,
              decoration: InputDecoration(
                labelText: 'Patient',
                prefixIcon: const Icon(
                  Icons.person_outline,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              items: patients.map((patient) {
                return DropdownMenuItem<int>(
                  value: patient['id'],
                  child: Text(patient['name']),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedPatientId = value;
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Patient is required';
                }
                return null;
              },
            ),

            const SizedBox(height: 14),

            // Doctor
            DropdownButtonFormField<int>(
              value: selectedDoctorId,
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
                  selectedDoctorId = value;
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Doctor is required';
                }
                return null;
              },
            ),

            const SizedBox(height: 20),

            // Date
            _dateField(),

            // Time
            _timeField(),

            const SizedBox(height: 20),

            _sectionTitle('Reason'),

            TextFormField(
              controller: reasonController,
              maxLines: 4,
              validator: (value) {
                if (value == null ||
                    value.trim().isEmpty) {
                  return 'Reason is required';
                }

                if (value.length > 500) {
                  return 'Reason cannot exceed 500 characters';
                }

                return null;
              },
              decoration: InputDecoration(
                labelText: 'Reason for Appointment',
                hintText: 'Enter reason...',
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(bottom: 65),
                  child: Icon(
                    Icons.medical_information_outlined,
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 20),

            _sectionTitle('Notes'),

            TextFormField(
              controller: notesController,
              maxLines: 5,
              validator: (value) {
                if (value != null && value.length > 1000) {
                  return 'Notes cannot exceed 1000 characters';
                }

                return null;
              },
              decoration: InputDecoration(
                labelText: 'Notes',
                hintText: 'Additional notes...',
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(bottom: 80),
                  child: Icon(Icons.notes_outlined),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              height: 52,
              child: FilledButton.icon(
                onPressed: _createAppointment,
                icon: const Icon(
                  Icons.calendar_month_outlined,
                ),
                label: const Text(
                  'Create Appointment',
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

  Widget _dateField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        onTap: _selectDate,
        borderRadius: BorderRadius.circular(14),
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: 'Appointment Date',
            prefixIcon: const Icon(
              Icons.calendar_today_outlined,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: Text(
            appointmentDate == null
                ? 'Select appointment date'
                : '${appointmentDate!.day.toString().padLeft(2, '0')}/'
                '${appointmentDate!.month.toString().padLeft(2, '0')}/'
                '${appointmentDate!.year}',
          ),
        ),
      ),
    );
  }

  Widget _timeField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        onTap: _selectTime,
        borderRadius: BorderRadius.circular(14),
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: 'Appointment Time',
            prefixIcon: const Icon(
              Icons.access_time_outlined,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: Text(
            appointmentTime == null
                ? 'Select appointment time'
                : appointmentTime!.format(context),
          ),
        ),
      ),
    );
  }

  Future<void> _selectDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (selected != null) {
      setState(() {
        appointmentDate = selected;
      });
    }
  }

  Future<void> _selectTime() async {
    final selected = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(
        hour: 9,
        minute: 0,
      ),
    );

    if (selected != null) {
      setState(() {
        appointmentTime = selected;
      });
    }
  }

  void _createAppointment() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (appointmentDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please select appointment date',
          ),
        ),
      );
      return;
    }

    if (appointmentTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please select appointment time',
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Appointment form is valid!',
        ),
      ),
    );

    // ASP.NET API connection will be added later.
  }
}