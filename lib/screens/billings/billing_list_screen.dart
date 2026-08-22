import 'package:flutter/material.dart';
import 'billing_details_screen.dart';
import 'billing_create_screen.dart';

class BillingListScreen extends StatefulWidget {
  const BillingListScreen({super.key});

  @override
  State<BillingListScreen> createState() => _BillingListScreenState();
}

class _BillingListScreenState extends State<BillingListScreen> {
  final TextEditingController _searchController =
  TextEditingController();

  String searchText = '';
  String? selectedPaymentStatus;

  final List<Map<String, dynamic>> bills = [
    {
      'id': 1,
      'patientId': 1,
      'patientName': 'Rahim Ahmed',
      'appointmentId': 1,
      'consultationFee': 1000.00,
      'medicationCost': 500.00,
      'labCharges': 800.00,
      'otherCharges': 100.00,
      'amount': 2400.00,
      'billingDate': '2026-08-20',
      'dueDate': '2026-08-30',
      'status': 'Pending',
      'paymentStatus': 'Unpaid',
      'description': 'Consultation and laboratory charges',
    },
    {
      'id': 2,
      'patientId': 2,
      'patientName': 'Nusrat Jahan',
      'appointmentId': 2,
      'consultationFee': 1200.00,
      'medicationCost': 300.00,
      'labCharges': 0.00,
      'otherCharges': 0.00,
      'amount': 1500.00,
      'billingDate': '2026-08-18',
      'dueDate': '2026-08-25',
      'status': 'Paid',
      'paymentStatus': 'Paid',
      'description': 'Doctor consultation',
    },
    {
      'id': 3,
      'patientId': 3,
      'patientName': 'Karim Hasan',
      'appointmentId': 3,
      'consultationFee': 1000.00,
      'medicationCost': 700.00,
      'labCharges': 1200.00,
      'otherCharges': 200.00,
      'amount': 3100.00,
      'billingDate': '2026-08-15',
      'dueDate': '2026-08-22',
      'status': 'Pending',
      'paymentStatus': 'Unpaid',
      'description': 'Full medical service',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get filteredBills {
    return bills.where((bill) {
      final search = searchText.toLowerCase();

      final patientName =
          bill['patientName']?.toString().toLowerCase() ?? '';

      final description =
          bill['description']?.toString().toLowerCase() ?? '';

      final matchesSearch =
          search.isEmpty ||
              patientName.contains(search) ||
              description.contains(search);

      final matchesPaymentStatus =
          selectedPaymentStatus == null ||
              bill['paymentStatus'] == selectedPaymentStatus;

      return matchesSearch && matchesPaymentStatus;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final visibleBills = filteredBills;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Billing',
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
        ],
      ),

      body: Column(
        children: [
          // Search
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
                hintText: 'Search bills...',
                prefixIcon: const Icon(
                  Icons.search,
                ),
                suffixIcon: searchText.isNotEmpty
                    ? IconButton(
                  icon: const Icon(
                    Icons.clear,
                  ),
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

          // Count
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            child: Row(
              children: [
                Text(
                  '${visibleBills.length} Bills',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                if (selectedPaymentStatus != null)
                  TextButton(
                    onPressed: () {
                      setState(() {
                        selectedPaymentStatus = null;
                      });
                    },
                    child: const Text(
                      'Clear Filter',
                    ),
                  ),
              ],
            ),
          ),

          // List
          Expanded(
            child: visibleBills.isEmpty
                ? const Center(
              child: Text(
                'No bills found',
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.fromLTRB(
                16,
                4,
                16,
                90,
              ),
              itemCount: visibleBills.length,
              itemBuilder: (context, index) {
                return _billingCard(
                  visibleBills[index],
                );
              },
            ),
          ),
        ],
      ),

      // New Bill
      floatingActionButton:
      FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
              const BillingCreateScreen(),
            ),
          );
        },
        icon: const Icon(
          Icons.add,
        ),
        label: const Text(
          'New Bill',
        ),
      ),
    );
  }

  Widget _billingCard(
      Map<String, dynamic> bill,
      ) {
    final patientName =
        bill['patientName']?.toString() ??
            'Unknown Patient';

    final paymentStatus =
        bill['paymentStatus']?.toString() ??
            'Unpaid';

    final description =
        bill['description']?.toString() ??
            'No description';

    final amount =
    _toDouble(bill['amount']);

    final bool isPaid =
        paymentStatus == 'Paid';

    return Card(
      margin: const EdgeInsets.only(
        bottom: 12,
      ),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),

        // Open details
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  BillingDetailsScreen(
                    bill: bill,
                  ),
            ),
          );
        },

        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    child: Text(
                      _getInitial(patientName),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(
                    width: 12,
                  ),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                          patientName,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(
                          height: 4,
                        ),

                        Text(
                          'Bill #${bill['id'] ?? 'N/A'}',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  _paymentBadge(
                    paymentStatus,
                    isPaid,
                  ),
                ],
              ),

              const SizedBox(
                height: 16,
              ),

              Row(
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    size: 18,
                  ),

                  const SizedBox(
                    width: 8,
                  ),

                  Text(
                    _formatDate(
                      bill['billingDate']
                          ?.toString(),
                    ),
                  ),

                  const Spacer(),

                  Text(
                    '৳${amount.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(
                height: 10,
              ),

              Row(
                children: [
                  const Icon(
                    Icons.description_outlined,
                    size: 18,
                  ),

                  const SizedBox(
                    width: 8,
                  ),

                  Expanded(
                    child: Text(
                      description,
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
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

  Widget _paymentBadge(
      String status,
      bool isPaid,
      ) {
    final color =
    isPaid ? Colors.green : Colors.orange;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius:
        BorderRadius.circular(20),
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

  String _getInitial(String name) {
    final text = name.trim();

    if (text.isEmpty) {
      return '?';
    }

    return text.substring(0, 1).toUpperCase();
  }

  double _toDouble(dynamic value) {
    if (value == null) {
      return 0.0;
    }

    if (value is num) {
      return value.toDouble();
    }

    return double.tryParse(
      value.toString(),
    ) ??
        0.0;
  }

  String _formatDate(String? date) {
    if (date == null || date.isEmpty) {
      return 'N/A';
    }

    final parsed =
    DateTime.tryParse(date);

    if (parsed == null) {
      return date;
    }

    return '${parsed.day.toString().padLeft(2, '0')}/'
        '${parsed.month.toString().padLeft(2, '0')}/'
        '${parsed.year}';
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
        String? tempStatus =
            selectedPaymentStatus;

        return StatefulBuilder(
          builder: (
              context,
              setSheetState,
              ) {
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
                    'Filter Bills',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  DropdownButtonFormField<
                      String>(
                    value: tempStatus,
                    decoration:
                    const InputDecoration(
                      labelText:
                      'Payment Status',
                      border:
                      OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: null,
                        child: Text('All'),
                      ),
                      DropdownMenuItem(
                        value: 'Paid',
                        child: Text('Paid'),
                      ),
                      DropdownMenuItem(
                        value: 'Unpaid',
                        child: Text('Unpaid'),
                      ),
                    ],
                    onChanged: (value) {
                      setSheetState(() {
                        tempStatus = value;
                      });
                    },
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        setState(() {
                          selectedPaymentStatus =
                              tempStatus;
                        });

                        Navigator.pop(
                          context,
                        );
                      },
                      child: const Text(
                        'Apply Filter',
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          selectedPaymentStatus =
                          null;
                        });

                        Navigator.pop(
                          context,
                        );
                      },
                      child: const Text(
                        'Reset Filter',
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