import 'package:flutter/material.dart';
import 'patient_details_screen.dart';
import 'patient_create_screen.dart';

class PatientListScreen extends StatefulWidget {
  const PatientListScreen({super.key});

  @override
  State<PatientListScreen> createState() => _PatientListScreenState();
}

class _PatientListScreenState extends State<PatientListScreen> {
  final TextEditingController _searchController = TextEditingController();

  String searchText = '';
  String? selectedGender;
  String? selectedBloodType;
  int? selectedDoctorId;
  bool? selectedActiveStatus;
  int? minAge;
  int? maxAge;

  String sortBy = 'LastName';
  bool sortAscending = true;

  // Temporary UI data.
  // Later this will come from your ASP.NET backend.
  final List<Map<String, dynamic>> patients = [
    {
      'id': 1,
      'firstName': 'Rahim',
      'lastName': 'Ahmed',
      'email': 'rahim@example.com',
      'phone': '01710000001',
      'gender': 'Male',
      'dateOfBirth': '1995-05-12',
      'bloodType': 'A+',
      'medicalHistory': 'Diabetes',
      'assignedDoctorId': 1,
      'assignedDoctor': 'Dr. John Smith',
      'isActive': true,
    },
    {
      'id': 2,
      'firstName': 'Nusrat',
      'lastName': 'Jahan',
      'email': 'nusrat@example.com',
      'phone': '01710000002',
      'gender': 'Female',
      'dateOfBirth': '1998-08-20',
      'bloodType': 'B+',
      'medicalHistory': 'None',
      'assignedDoctorId': 2,
      'assignedDoctor': 'Dr. Sarah Khan',
      'isActive': true,
    },
    {
      'id': 3,
      'firstName': 'Karim',
      'lastName': 'Hasan',
      'email': 'karim@example.com',
      'phone': '01710000003',
      'gender': 'Male',
      'dateOfBirth': '1985-02-10',
      'bloodType': 'O+',
      'medicalHistory': 'Hypertension',
      'assignedDoctorId': 1,
      'assignedDoctor': 'Dr. John Smith',
      'isActive': false,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get filteredPatients {
    var result = patients.where((patient) {
      final name =
      '${patient['firstName']} ${patient['lastName']}'.toLowerCase();

      final email = patient['email'].toString().toLowerCase();
      final phone = patient['phone'].toString().toLowerCase();
      final insurance =
      (patient['insuranceProvider'] ?? '').toString().toLowerCase();

      final search = searchText.toLowerCase();

      final matchesSearch =
          search.isEmpty ||
              name.contains(search) ||
              email.contains(search) ||
              phone.contains(search) ||
              insurance.contains(search);

      final matchesGender =
          selectedGender == null ||
              patient['gender'] == selectedGender;

      final matchesBloodType =
          selectedBloodType == null ||
              patient['bloodType'] == selectedBloodType;

      final matchesDoctor =
          selectedDoctorId == null ||
              patient['assignedDoctorId'] == selectedDoctorId;

      final matchesActive =
          selectedActiveStatus == null ||
              patient['isActive'] == selectedActiveStatus;

      final age = _calculateAge(patient['dateOfBirth']);

      final matchesMinAge =
          minAge == null || age >= minAge!;

      final matchesMaxAge =
          maxAge == null || age <= maxAge!;

      return matchesSearch &&
          matchesGender &&
          matchesBloodType &&
          matchesDoctor &&
          matchesActive &&
          matchesMinAge &&
          matchesMaxAge;
    }).toList();

    result.sort((a, b) {
      dynamic first;
      dynamic second;

      switch (sortBy) {
        case 'FirstName':
          first = a['firstName'];
          second = b['firstName'];
          break;

        case 'DateOfBirth':
          first = a['dateOfBirth'];
          second = b['dateOfBirth'];
          break;

        case 'RegistrationDate':
          first = a['registrationDate'] ?? '';
          second = b['registrationDate'] ?? '';
          break;

        case 'AssignedDoctorId':
          first = a['assignedDoctorId'] ?? 0;
          second = b['assignedDoctorId'] ?? 0;
          break;

        default:
          first = a['lastName'];
          second = b['lastName'];
      }

      final comparison =
      first.toString().compareTo(second.toString());

      return sortAscending ? comparison : -comparison;
    });

    return result;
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

  @override
  Widget build(BuildContext context) {
    final visiblePatients = filteredPatients;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Patients',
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
                value: 'FirstName',
                child: Text('First Name'),
              ),
              PopupMenuItem(
                value: 'LastName',
                child: Text('Last Name'),
              ),
              PopupMenuItem(
                value: 'DateOfBirth',
                child: Text('Date of Birth'),
              ),
              PopupMenuItem(
                value: 'RegistrationDate',
                child: Text('Registration Date'),
              ),
              PopupMenuItem(
                value: 'AssignedDoctorId',
                child: Text('Assigned Doctor'),
              ),
            ],
          ),
        ],
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search patients...',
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
                  '${visiblePatients.length} Patients',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                if (_hasActiveFilters())
                  TextButton(
                    onPressed: _clearFilters,
                    child: const Text('Clear Filters'),
                  ),
              ],
            ),
          ),

          Expanded(
            child: visiblePatients.isEmpty
                ? const Center(
              child: Text(
                'No patients found',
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
              itemCount: visiblePatients.length,
              itemBuilder: (context, index) {
                return _patientCard(
                  visiblePatients[index],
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
              const PatientCreateScreen(),
            ),
          );
        },
        icon: const Icon(Icons.person_add_outlined),
        label: const Text('Add Patient'),
      ),
    );
  }

  Widget _patientCard(Map<String, dynamic> patient) {
    final fullName =
        '${patient['firstName']} ${patient['lastName']}';

    final bool isActive = patient['isActive'] ?? true;

    final age = _calculateAge(
      patient['dateOfBirth'],
    );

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
                  PatientDetailsScreen(
                    patient: patient,
                  ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                child: Text(
                  patient['firstName'][0],
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      fullName,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      '$age years • ${patient['gender']}',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      'Blood Type: ${patient['bloodType']}',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Row(
                      children: [
                        Icon(
                          isActive
                              ? Icons.check_circle
                              : Icons.cancel,
                          size: 15,
                          color: isActive
                              ? Colors.green
                              : Colors.red,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          isActive
                              ? 'Active'
                              : 'Inactive',
                          style: TextStyle(
                            fontSize: 13,
                            color: isActive
                                ? Colors.green
                                : Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }

  bool _hasActiveFilters() {
    return selectedGender != null ||
        selectedBloodType != null ||
        selectedDoctorId != null ||
        selectedActiveStatus != null ||
        minAge != null ||
        maxAge != null;
  }

  void _clearFilters() {
    setState(() {
      selectedGender = null;
      selectedBloodType = null;
      selectedDoctorId = null;
      selectedActiveStatus = null;
      minAge = null;
      maxAge = null;
    });
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (context) {
        String? tempGender = selectedGender;
        String? tempBloodType = selectedBloodType;
        bool? tempActive = selectedActiveStatus;
        int? tempDoctor = selectedDoctorId;

        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 24,
                bottom: MediaQuery.of(context)
                    .viewInsets
                    .bottom +
                    24,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Filter Patients',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    DropdownButtonFormField<String>(
                      value: tempGender,
                      decoration:
                      const InputDecoration(
                        labelText: 'Gender',
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: null,
                          child: Text('All Genders'),
                        ),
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
                        setSheetState(() {
                          tempGender = value;
                        });
                      },
                    ),

                    const SizedBox(height: 14),

                    DropdownButtonFormField<String>(
                      value: tempBloodType,
                      decoration:
                      const InputDecoration(
                        labelText: 'Blood Type',
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: null,
                          child: Text('All Blood Types'),
                        ),
                        DropdownMenuItem(
                          value: 'A+',
                          child: Text('A+'),
                        ),
                        DropdownMenuItem(
                          value: 'A-',
                          child: Text('A-'),
                        ),
                        DropdownMenuItem(
                          value: 'B+',
                          child: Text('B+'),
                        ),
                        DropdownMenuItem(
                          value: 'B-',
                          child: Text('B-'),
                        ),
                        DropdownMenuItem(
                          value: 'AB+',
                          child: Text('AB+'),
                        ),
                        DropdownMenuItem(
                          value: 'AB-',
                          child: Text('AB-'),
                        ),
                        DropdownMenuItem(
                          value: 'O+',
                          child: Text('O+'),
                        ),
                        DropdownMenuItem(
                          value: 'O-',
                          child: Text('O-'),
                        ),
                      ],
                      onChanged: (value) {
                        setSheetState(() {
                          tempBloodType = value;
                        });
                      },
                    ),

                    const SizedBox(height: 14),

                    DropdownButtonFormField<bool>(
                      value: tempActive,
                      decoration:
                      const InputDecoration(
                        labelText: 'Status',
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: null,
                          child: Text('All Patients'),
                        ),
                        DropdownMenuItem(
                          value: true,
                          child: Text('Active'),
                        ),
                        DropdownMenuItem(
                          value: false,
                          child: Text('Inactive'),
                        ),
                      ],
                      onChanged: (value) {
                        setSheetState(() {
                          tempActive = value;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () {
                          setState(() {
                            selectedGender = tempGender;
                            selectedBloodType =
                                tempBloodType;
                            selectedActiveStatus =
                                tempActive;
                            selectedDoctorId =
                                tempDoctor;
                          });

                          Navigator.pop(context);
                        },
                        child: const Text(
                          'Apply Filters',
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: () {
                          _clearFilters();
                          Navigator.pop(context);
                        },
                        child: const Text(
                          'Reset Filters',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}