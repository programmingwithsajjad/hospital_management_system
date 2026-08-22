import 'package:flutter/material.dart';

class BillingEditScreen extends StatefulWidget {
  final Map<String, dynamic> bill;

  const BillingEditScreen({
    super.key,
    required this.bill,
  });

  @override
  State<BillingEditScreen> createState() =>
      _BillingEditScreenState();
}

class _BillingEditScreenState
    extends State<BillingEditScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController consultationController;
  late final TextEditingController medicationController;
  late final TextEditingController labController;
  late final TextEditingController otherController;
  late final TextEditingController descriptionController;

  DateTime? billingDate;
  DateTime? dueDate;

  int? selectedPatientId;
  int? selectedAppointmentId;

  String paymentStatus = 'Unpaid';
  String status = 'Pending';

  final List<Map<String, dynamic>> patients = [
    {'id': 1, 'name': 'Rahim Ahmed'},
    {'id': 2, 'name': 'Nusrat Jahan'},
    {'id': 3, 'name': 'Karim Hasan'},
  ];

  final List<Map<String, dynamic>> appointments = [
    {
      'id': 1,
      'patientId': 1,
      'title': 'Rahim Ahmed • Dr. John Smith',
    },
    {
      'id': 2,
      'patientId': 2,
      'title': 'Nusrat Jahan • Dr. Sarah Khan',
    },
    {
      'id': 3,
      'patientId': 3,
      'title': 'Karim Hasan • Dr. John Smith',
    },
  ];

  @override
  void initState() {
    super.initState();

    final bill = widget.bill;

    selectedPatientId = bill['patientId'];
    selectedAppointmentId = bill['appointmentId'];

    paymentStatus =
        bill['paymentStatus'] ?? 'Unpaid';

    status = bill['status'] ?? 'Pending';

    consultationController = TextEditingController(
      text: _numberText(bill['consultationFee']),
    );

    medicationController = TextEditingController(
      text: _numberText(bill['medicationCost']),
    );

    labController = TextEditingController(
      text: _numberText(bill['labCharges']),
    );

    otherController = TextEditingController(
      text: _numberText(bill['otherCharges']),
    );

    descriptionController = TextEditingController(
      text: bill['description']?.toString() ?? '',
    );

    billingDate = _parseDate(bill['billingDate']);
    dueDate = _parseDate(bill['dueDate']);

    consultationController.addListener(_refresh);
    medicationController.addListener(_refresh);
    labController.addListener(_refresh);
    otherController.addListener(_refresh);
  }

  String _numberText(dynamic value) {
    if (value == null) return '0';

    return value.toString();
  }

  DateTime? _parseDate(dynamic value) {
    if (value == null) return null;

    return DateTime.tryParse(value.toString());
  }

  double _amount(TextEditingController controller) {
    return double.tryParse(controller.text) ?? 0;
  }

  double get totalAmount {
    return _amount(consultationController) +
        _amount(medicationController) +
        _amount(labController) +
        _amount(otherController);
  }

  void _refresh() {
    setState(() {});
  }

  @override
  void dispose() {
    consultationController.dispose();
    medicationController.dispose();
    labController.dispose();
    otherController.dispose();
    descriptionController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Edit Bill',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _sectionTitle('Billing Information'),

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
              value: selectedAppointmentId,
              decoration: InputDecoration(
                labelText: 'Appointment',
                prefixIcon: const Icon(
                  Icons.calendar_month_outlined,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              items: appointments
                  .where(
                    (appointment) =>
                selectedPatientId == null ||
                    appointment['patientId'] ==
                        selectedPatientId,
              )
                  .map((appointment) {
                return DropdownMenuItem<int>(
                  value: appointment['id'],
                  child: Text(appointment['title']),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedAppointmentId = value;
                });
              },
            ),

            const SizedBox(height: 20),

            _sectionTitle('Charges'),

            _moneyField(
              controller: consultationController,
              label: 'Consultation Fee',
              icon: Icons.medical_services_outlined,
            ),

            _moneyField(
              controller: medicationController,
              label: 'Medication Cost',
              icon: Icons.medication_outlined,
            ),

            _moneyField(
              controller: labController,
              label: 'Lab Charges',
              icon: Icons.biotech_outlined,
            ),

            _moneyField(
              controller: otherController,
              label: 'Other Charges',
              icon: Icons.more_horiz,
            ),

            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: Colors.purple.withOpacity(0.10),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.calculate_outlined,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Total Amount',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    '৳${totalAmount.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            _sectionTitle('Dates'),

            _dateField(
              label: 'Billing Date',
              date: billingDate,
              onTap: _selectBillingDate,
            ),

            _dateField(
              label: 'Due Date',
              date: dueDate,
              onTap: _selectDueDate,
              optional: true,
            ),

            const SizedBox(height: 20),

            _sectionTitle('Payment'),

            DropdownButtonFormField<String>(
              value: paymentStatus,
              decoration: InputDecoration(
                labelText: 'Payment Status',
                prefixIcon: const Icon(
                  Icons.payment_outlined,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Unpaid',
                  child: Text('Unpaid'),
                ),
                DropdownMenuItem(
                  value: 'Paid',
                  child: Text('Paid'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    paymentStatus = value;
                  });
                }
              },
            ),

            const SizedBox(height: 14),

            DropdownButtonFormField<String>(
              value: status,
              decoration: InputDecoration(
                labelText: 'Billing Status',
                prefixIcon: const Icon(
                  Icons.info_outline,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Pending',
                  child: Text('Pending'),
                ),
                DropdownMenuItem(
                  value: 'Paid',
                  child: Text('Paid'),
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

            const SizedBox(height: 20),

            _sectionTitle('Description'),

            TextFormField(
              controller: descriptionController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: 'Description',
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(bottom: 60),
                  child: Icon(
                    Icons.description_outlined,
                  ),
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
                onPressed: _saveBill,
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

  Widget _moneyField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(
          decimal: true,
        ),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          prefixText: '৳ ',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return null;
          }

          final amount = double.tryParse(value);

          if (amount == null) {
            return 'Enter a valid amount';
          }

          if (amount < 0) {
            return 'Amount cannot be negative';
          }

          return null;
        },
      ),
    );
  }

  Widget _dateField({
    required String label,
    required DateTime? date,
    required VoidCallback onTap,
    bool optional = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: InputDecorator(
          decoration: InputDecoration(
            labelText:
            optional ? '$label (Optional)' : label,
            prefixIcon: const Icon(
              Icons.calendar_today_outlined,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: Text(
            date == null
                ? 'Select $label'
                : '${date.day.toString().padLeft(2, '0')}/'
                '${date.month.toString().padLeft(2, '0')}/'
                '${date.year}',
          ),
        ),
      ),
    );
  }

  Future<void> _selectBillingDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: billingDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (selected != null) {
      setState(() {
        billingDate = selected;
      });
    }
  }

  Future<void> _selectDueDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: dueDate ?? billingDate ?? DateTime.now(),
      firstDate: billingDate ?? DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (selected != null) {
      setState(() {
        dueDate = selected;
      });
    }
  }

  void _saveBill() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (totalAmount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Total amount must be greater than zero',
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Bill updated successfully!',
        ),
      ),
    );

    // ASP.NET API update will be connected later.

    Navigator.pop(context);
  }
}