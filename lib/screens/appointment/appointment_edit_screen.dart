import 'package:flutter/material.dart';

class AppointmentEditScreen extends StatefulWidget {
  final Map<String, dynamic> appointment;

  const AppointmentEditScreen({
    super.key,
    required this.appointment,
  });

  @override
  State<AppointmentEditScreen> createState() =>
      _AppointmentEditScreenState();
}

class _AppointmentEditScreenState
    extends State<AppointmentEditScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController reasonController;
  late final TextEditingController notesController;

  DateTime? appointmentDate;
  TimeOfDay? appointmentTime;

  int? selectedPatientId;
  int? selectedDoctorId;
  String status = 'Scheduled';

  final List<Map<String, dynamic>> patients = [
    {'id': 1, 'name': 'Rahim Ahmed'},
    {'id': 2, 'name': 'Nusrat Jahan'},
    {'id': 3, 'name': 'Karim Hasan'},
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
  void initState() {
    super.initState();

    final appointment = widget.appointment;

    selectedPatientId = appointment['patientId'];
    selectedDoctorId = appointment['doctorId'];

    status = appointment['status'] ?? 'Scheduled';

    reasonController = TextEditingController(
      text: appointment['reason']?.toString() ?? '',
    );

    notesController = TextEditingController(
      text: appointment['notes']?.toString() ?? '',
    );

    if (appointment['appointmentDate'] != null) {
      appointmentDate = DateTime.tryParse(
        appointment['appointmentDate'].toString(),
      );
    }

    if (appointment['appointmentTime'] != null) {
      final time =
      appointment['appointmentTime'].toString().split(':');

      if (time.length >= 2) {
        appointmentTime = TimeOfDay(
          hour: int.tryParse(time[0]) ?? 9,
          minute: int.tryParse(time[1]) ?? 0,
        );
      }
    }
  }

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
          'Edit Appointment',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _sectionTitle('Appointment Information'),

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

            _dateField(),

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
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(bottom: 80),
                  child: Icon(Icons.notes_outlined),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 20),

            _sectionTitle('Appointment Status'),

            DropdownButtonFormField<String>(
              value: status,
              decoration: InputDecoration(
                labelText: 'Status',
                prefixIcon: const Icon(
                  Icons.info_outline,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Scheduled',
                  child: Text('Scheduled'),
                ),
                DropdownMenuItem(
                  value: 'Completed',
                  child: Text('Completed'),
                ),
                DropdownMenuItem(
                  value: 'Cancelled',
                  child: Text('Cancelled'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    status = value;
                  });
                }
              },
            ),

            const SizedBox(height: 30),

            SizedBox(
              height: 52,
              child: FilledButton.icon(
                onPressed: _saveAppointment,
                icon: const Icon(Icons.save_outlined),
                label: const Text(
                  'Save Changes',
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
      initialDate: appointmentDate ?? DateTime.now(),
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
      initialTime:
      appointmentTime ?? const TimeOfDay(hour: 9, minute: 0),
    );

    if (selected != null) {
      setState(() {
        appointmentTime = selected;
      });
    }
  }

  void _saveAppointment() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (appointmentDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select appointment date'),
        ),
      );
      return;
    }

    if (appointmentTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select appointment time'),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Appointment updated successfully!',
        ),
      ),
    );

    // ASP.NET API update will be connected later.
    Navigator.pop(context);
  }
}