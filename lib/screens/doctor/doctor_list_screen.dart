import 'package:flutter/material.dart';
import 'doctor_create_screen.dart';
import 'doctor_details_screen.dart';

class DoctorListScreen extends StatefulWidget {
  const DoctorListScreen({super.key});

  @override
  State<DoctorListScreen> createState() =>
      _DoctorListScreenState();
}

class _DoctorListScreenState
    extends State<DoctorListScreen> {
  final TextEditingController _searchController =
  TextEditingController();

  String searchText = '';

  String? selectedSpecialty;
  bool? selectedActiveStatus;

  String sortBy = 'LastName';
  bool sortAscending = true;

  final List<Map<String, dynamic>> doctors = [
    {
      'id': 1,
      'firstName': 'John',
      'lastName': 'Smith',
      'email': 'john@example.com',
      'phone': '01700000001',
      'specialty': 'Cardiology',
      'qualification': 'MBBS, FCPS',
      'yearsOfExperience': 10,
      'consultationFee': 1000.0,
      'bio': 'Experienced cardiologist.',
      'consultingHours': '5:00 PM - 9:00 PM',
      'availableDays': 'Saturday - Thursday',
      'isActive': true,
    },
    {
      'id': 2,
      'firstName': 'Sarah',
      'lastName': 'Khan',
      'email': 'sarah@example.com',
      'phone': '01700000002',
      'specialty': 'Neurology',
      'qualification': 'MBBS, MD',
      'yearsOfExperience': 7,
      'consultationFee': 1200.0,
      'bio': 'Neurology specialist.',
      'consultingHours': '4:00 PM - 8:00 PM',
      'availableDays': 'Sunday - Thursday',
      'isActive': true,
    },
    {
      'id': 3,
      'firstName': 'David',
      'lastName': 'Rahman',
      'email': 'david@example.com',
      'phone': '01700000003',
      'specialty': 'Orthopedics',
      'qualification': 'MBBS, MS',
      'yearsOfExperience': 5,
      'consultationFee': 800.0,
      'bio': 'Orthopedic specialist.',
      'consultingHours': '6:00 PM - 9:00 PM',
      'availableDays': 'Saturday - Wednesday',
      'isActive': false,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get filteredDoctors {
    var result = doctors.where((doctor) {
      final firstName =
      doctor['firstName'].toString();

      final lastName =
      doctor['lastName'].toString();

      final email =
      doctor['email'].toString();

      final phone =
      doctor['phone'].toString();

      final specialty =
      doctor['specialty'].toString();

      final name =
      '$firstName $lastName'.toLowerCase();

      final search =
      searchText.toLowerCase();

      final matchesSearch =
          search.isEmpty ||
              name.contains(search) ||
              email.toLowerCase().contains(search) ||
              phone.contains(search) ||
              specialty.toLowerCase().contains(search);

      final matchesSpecialty =
          selectedSpecialty == null ||
              specialty == selectedSpecialty;

      final matchesActive =
          selectedActiveStatus == null ||
              doctor['isActive'] ==
                  selectedActiveStatus;

      return matchesSearch &&
          matchesSpecialty &&
          matchesActive;
    }).toList();

    result.sort((a, b) {
      dynamic first;
      dynamic second;

      switch (sortBy) {
        case 'FirstName':
          first = a['firstName'];
          second = b['firstName'];
          break;

        case 'Specialty':
          first = a['specialty'];
          second = b['specialty'];
          break;

        case 'YearsOfExperience':
          first =
              a['yearsOfExperience'] ?? 0;
          second =
              b['yearsOfExperience'] ?? 0;
          break;

        default:
          first = a['lastName'];
          second = b['lastName'];
      }

      final comparison = first
          .toString()
          .compareTo(second.toString());

      return sortAscending
          ? comparison
          : -comparison;
    });

    return result;
  }

  @override
  Widget build(BuildContext context) {
    final doctorsToShow = filteredDoctors;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Doctors',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            icon: const Icon(
              Icons.filter_alt_outlined,
            ),
            onPressed: _showFilterSheet,
          ),

          PopupMenuButton<String>(
            icon: const Icon(Icons.sort),

            onSelected: (value) {
              setState(() {
                if (sortBy == value) {
                  sortAscending =
                  !sortAscending;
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
                value: 'Specialty',
                child: Text('Specialty'),
              ),
              PopupMenuItem(
                value: 'YearsOfExperience',
                child: Text('Experience'),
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
                hintText: 'Search doctors...',
                prefixIcon:
                const Icon(Icons.search),

                suffixIcon:
                searchText.isNotEmpty
                    ? IconButton(
                  icon: const Icon(
                    Icons.clear,
                  ),
                  onPressed: () {
                    _searchController
                        .clear();

                    setState(() {
                      searchText = '';
                    });
                  },
                )
                    : null,

                filled: true,

                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(16),
                  borderSide:
                  BorderSide.none,
                ),
              ),
            ),
          ),

          Padding(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),

            child: Row(
              children: [
                Text(
                  '${doctorsToShow.length} Doctors',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const Spacer(),

                if (selectedSpecialty != null ||
                    selectedActiveStatus != null)
                  TextButton(
                    onPressed: () {
                      setState(() {
                        selectedSpecialty = null;
                        selectedActiveStatus =
                        null;
                      });
                    },
                    child:
                    const Text('Clear Filters'),
                  ),
              ],
            ),
          ),

          Expanded(
            child: doctorsToShow.isEmpty
                ? const Center(
              child: Text(
                'No doctors found',
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
            )
                : ListView.builder(
              padding:
              const EdgeInsets.fromLTRB(
                16,
                4,
                16,
                90,
              ),

              itemCount:
              doctorsToShow.length,

              itemBuilder:
                  (context, index) {
                return _doctorCard(
                  doctorsToShow[index],
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton:
      FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  DoctorCreateScreen(
                    doctors: doctors,
                  ),
            ),
          );

          setState(() {});
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Doctor'),
      ),
    );
  }

  Widget _doctorCard(
      Map<String, dynamic> doctor,
      ) {
    final firstName =
        doctor['firstName']?.toString() ?? '';

    final lastName =
        doctor['lastName']?.toString() ?? '';

    final fullName =
    '$firstName $lastName'.trim();

    final specialty =
        doctor['specialty']?.toString() ?? '';

    final bool isActive =
        doctor['isActive'] == true;

    return Card(
      margin:
      const EdgeInsets.only(bottom: 12),

      elevation: 2,

      shape: RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),
      ),

      child: InkWell(
        borderRadius:
        BorderRadius.circular(18),

        onTap: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  DoctorDetailsScreen(
                    doctor: doctor,
                    doctors: doctors,
                  ),
            ),
          );

          setState(() {});
        },

        child: Padding(
          padding:
          const EdgeInsets.all(16),

          child: Row(
            children: [
              CircleAvatar(
                radius: 30,

                child: Text(
                  _getInitial(firstName),
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight:
                    FontWeight.bold,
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
                      'Dr. $fullName',

                      style:
                      const TextStyle(
                        fontSize: 17,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      specialty.isEmpty
                          ? 'Specialty not specified'
                          : specialty,

                      style: TextStyle(
                        fontSize: 14,
                        color:
                        Colors.grey.shade600,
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

              const Icon(
                Icons.chevron_right,
              ),
            ],
          ),
        ),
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

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,

      shape:
      const RoundedRectangleBorder(
        borderRadius:
        BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),

      builder: (context) {
        return StatefulBuilder(
          builder:
              (context, setSheetState) {
            final specialties = doctors
                .map(
                  (doctor) =>
              doctor['specialty']
                  ?.toString() ??
                  '',
            )
                .where(
                  (value) =>
              value.isNotEmpty,
            )
                .toSet()
                .toList();

            return Padding(
              padding:
              const EdgeInsets.all(24),

              child: Column(
                mainAxisSize:
                MainAxisSize.min,

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [
                  const Text(
                    'Filter Doctors',

                    style: TextStyle(
                      fontSize: 22,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  DropdownButtonFormField<String>(
                    value: selectedSpecialty,

                    decoration:
                    const InputDecoration(
                      labelText: 'Specialty',
                      border:
                      OutlineInputBorder(),
                    ),

                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child:
                        Text('All Specialties'),
                      ),

                      ...specialties.map(
                            (specialty) =>
                            DropdownMenuItem(
                              value: specialty,
                              child:
                              Text(specialty),
                            ),
                      ),
                    ],

                    onChanged: (value) {
                      setState(() {
                        selectedSpecialty =
                            value;
                      });

                      setSheetState(() {});
                    },
                  ),

                  const SizedBox(height: 16),

                  DropdownButtonFormField<bool>(
                    value:
                    selectedActiveStatus,

                    decoration:
                    const InputDecoration(
                      labelText: 'Status',
                      border:
                      OutlineInputBorder(),
                    ),

                    items: const [
                      DropdownMenuItem(
                        value: null,
                        child:
                        Text('All Doctors'),
                      ),
                      DropdownMenuItem(
                        value: true,
                        child:
                        Text('Active'),
                      ),
                      DropdownMenuItem(
                        value: false,
                        child:
                        Text('Inactive'),
                      ),
                    ],

                    onChanged: (value) {
                      setState(() {
                        selectedActiveStatus =
                            value;
                      });

                      setSheetState(() {});
                    },
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,

                    child: FilledButton(
                      onPressed: () {
                        Navigator.pop(
                          context,
                        );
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
                        setState(() {
                          selectedSpecialty =
                          null;
                          selectedActiveStatus =
                          null;
                        });

                        Navigator.pop(
                          context,
                        );
                      },

                      child: const Text(
                        'Reset Filters',
                      ),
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