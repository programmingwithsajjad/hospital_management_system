import 'package:flutter/material.dart';
import 'appointment_details_screen.dart';
import 'appointment_create_screen.dart';

class AppointmentListScreen extends StatefulWidget {
  const AppointmentListScreen({super.key});

  @override
  State<AppointmentListScreen> createState() =>
      _AppointmentListScreenState();
}

class _AppointmentListScreenState
    extends State<AppointmentListScreen> {
  final TextEditingController _searchController =
  TextEditingController();

  String searchText = '';
  String? selectedStatus;

  String sortBy = 'AppointmentDate';
  bool sortAscending = true;

  final List<Map<String, dynamic>> appointments = [
    {
      'id': 1,
      'patientId': 1,
      'patientName': 'Rahim Ahmed',
      'doctorId': 1,
      'doctorName': 'Dr. John Smith',
      'specialty': 'Cardiology',
      'appointmentDate': '2026-08-25',
      'appointmentTime': '09:00',
      'reason': 'Regular checkup',
      'status': 'Scheduled',
      'notes': 'Patient requested morning appointment.',
    },
    {
      'id': 2,
      'patientId': 2,
      'patientName': 'Nusrat Jahan',
      'doctorId': 2,
      'doctorName': 'Dr. Sarah Khan',
      'specialty': 'Neurology',
      'appointmentDate': '2026-08-25',
      'appointmentTime': '11:30',
      'reason': 'Headache consultation',
      'status': 'Completed',
      'notes': '',
    },
    {
      'id': 3,
      'patientId': 3,
      'patientName': 'Karim Hasan',
      'doctorId': 1,
      'doctorName': 'Dr. John Smith',
      'specialty': 'Cardiology',
      'appointmentDate': '2026-08-27',
      'appointmentTime': '14:00',
      'reason': 'Chest pain',
      'status': 'Cancelled',
      'notes': 'Patient cancelled appointment.',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get filteredAppointments {
    var result = appointments.where((appointment) {
      final search = searchText.toLowerCase();

      final patientName =
      appointment['patientName'].toString().toLowerCase();

      final doctorName =
      appointment['doctorName'].toString().toLowerCase();

      final reason =
      appointment['reason'].toString().toLowerCase();

      final specialty =
      appointment['specialty'].toString().toLowerCase();

      final matchesSearch =
          search.isEmpty ||
              patientName.contains(search) ||
              doctorName.contains(search) ||
              reason.contains(search) ||
              specialty.contains(search);

      final matchesStatus =
          selectedStatus == null ||
              appointment['status'] == selectedStatus;

      return matchesSearch && matchesStatus;
    }).toList();

    result.sort((a, b) {
      dynamic first;
      dynamic second;

      switch (sortBy) {
        case 'Patient':
          first = a['patientName'];
          second = b['patientName'];
          break;

        case 'Doctor':
          first = a['doctorName'];
          second = b['doctorName'];
          break;

        case 'Status':
          first = a['status'];
          second = b['status'];
          break;

        default:
          first = '${a['appointmentDate']} ${a['appointmentTime']}';
          second =
          '${b['appointmentDate']} ${b['appointmentTime']}';
      }

      final comparison =
      first.toString().compareTo(second.toString());

      return sortAscending ? comparison : -comparison;
    });

    return result;
  }

  @override
  Widget build(BuildContext context) {
    final visibleAppointments = filteredAppointments;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Appointments',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_alt_outlined),
            onPressed: _showFilterSheet,
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort),
            onSelected: (value) {
              setState(() {
                if (sortBy == value) {
                  sortAscending = !sortAscending;
                } else {
                  sortBy = value;
                  sortAscending = true;
                }
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'AppointmentDate',
                child: Text('Date & Time'),
              ),
              PopupMenuItem(
                value: 'Patient',
                child: Text('Patient'),
              ),
              PopupMenuItem(
                value: 'Doctor',
                child: Text('Doctor'),
              ),
              PopupMenuItem(
                value: 'Status',
                child: Text('Status'),
              ),
            ],
          ),
        ],
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              16,
              12,
              16,
              8,
            ),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search appointments...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchText.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();

                    setState(() {
                      searchText = '';
                    });
                  },
                )
                    : null,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            child: Row(
              children: [
                Text(
                  '${visibleAppointments.length} Appointments',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                if (selectedStatus != null)
                  TextButton(
                    onPressed: () {
                      setState(() {
                        selectedStatus = null;
                      });
                    },
                    child: const Text('Clear Filter'),
                  ),
              ],
            ),
          ),

          Expanded(
            child: visibleAppointments.isEmpty
                ? const Center(
              child: Text(
                'No appointments found',
                style: TextStyle(fontSize: 16),
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.fromLTRB(
                16,
                4,
                16,
                90,
              ),
              itemCount: visibleAppointments.length,
              itemBuilder: (context, index) {
                return _appointmentCard(
                  visibleAppointments[index],
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
              const AppointmentCreateScreen(),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('New Appointment'),
      ),
    );
  }

  Widget _appointmentCard(
      Map<String, dynamic> appointment,
      ) {
    final status =
    appointment['status'].toString();

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  AppointmentDetailsScreen(
                    appointment: appointment,
                  ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    child: Text(
                      appointment['patientName'][0],
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                          appointment['patientName'],
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          appointment['doctorName'],
                          style: TextStyle(
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  _statusBadge(status),
                ],
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _formatDate(
                      appointment['appointmentDate'],
                    ),
                  ),
                  const SizedBox(width: 18),
                  const Icon(
                    Icons.access_time_outlined,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    appointment['appointmentTime'],
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  const Icon(
                    Icons.medical_information_outlined,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      appointment['reason'],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statusBadge(String status) {
    Color color;

    switch (status) {
      case 'Completed':
        color = Colors.green;
        break;

      case 'Cancelled':
        color = Colors.red;
        break;

      default:
        color = Colors.orange;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  String _formatDate(String date) {
    final parsed = DateTime.parse(date);

    return '${parsed.day.toString().padLeft(2, '0')}/'
        '${parsed.month.toString().padLeft(2, '0')}/'
        '${parsed.year}';
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (context) {
        String? tempStatus = selectedStatus;

        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Filter Appointments',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  DropdownButtonFormField<String>(
                    value: tempStatus,
                    decoration: const InputDecoration(
                      labelText: 'Status',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: null,
                        child: Text('All Statuses'),
                      ),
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
                      setSheetState(() {
                        tempStatus = value;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        setState(() {
                          selectedStatus = tempStatus;
                        });

                        Navigator.pop(context);
                      },
                      child: const Text('Apply Filter'),
                    ),
                  ),

                  const SizedBox(height: 10),

                  SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          selectedStatus = null;
                        });

                        Navigator.pop(context);
                      },
                      child: const Text('Reset Filter'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}