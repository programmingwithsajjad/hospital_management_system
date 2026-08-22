import 'dart:async';
import 'package:flutter/material.dart';

import '../doctor/doctor_list_screen.dart';
import '../patient/patient_list_screen.dart';
import '../appointment/appointment_list_screen.dart';
import '../billings/billing_list_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() =>
      _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Timer? _timer;

  String _typingText = '';
  int _messageIndex = 0;
  int _characterIndex = 0;
  bool _deleting = false;

  final List<String> _messages = [
    'Welcome to Hospital Management System',
  ];

  static const Color primary = Color(0xFF075985);
  static const Color secondary = Color(0xFF0891B2);
  static const Color background = Color(0xFFF6F9FC);

  @override
  void initState() {
    super.initState();
    _startTyping();
  }

  void _startTyping() {
    _timer = Timer.periodic(
      const Duration(milliseconds: 65),
          (_) {
        if (!mounted) return;

        final message = _messages[_messageIndex];

        setState(() {
          if (!_deleting) {
            if (_characterIndex < message.length) {
              _characterIndex++;

              _typingText = message.substring(
                0,
                _characterIndex,
              );
            } else {
              _deleting = true;
            }
          } else {
            if (_characterIndex > 0) {
              _characterIndex--;

              _typingText = message.substring(
                0,
                _characterIndex,
              );
            } else {
              _deleting = false;

              _messageIndex =
                  (_messageIndex + 1) % _messages.length;
            }
          }
        });
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,

        titleSpacing: 18,

        title: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    primary,
                    secondary,
                  ],
                ),
                borderRadius:
                BorderRadius.circular(13),
              ),
              child: const Icon(
                Icons.local_hospital_rounded,
                color: Colors.white,
                size: 24,
              ),
            ),

            const SizedBox(width: 11),

            const Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hospital Management',
                    style: TextStyle(
                      color: Color(0xFF111827),
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    'Created by Sajjad',
                    style: TextStyle(
                      color: Color(0xFF64748B),
                      fontSize: 9,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: Color(0xFF1E293B),
            ),
            onPressed: () {
              _showNotifications(context);
            },
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            16,
            10,
            16,
            28,
          ),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [
              _buildWelcomeCard(),

              const SizedBox(height: 22),

              _sectionHeader(
                'Overview',
                'Today, Hospital Summary',
              ),

              const SizedBox(height: 12),

              _buildOverviewGrid(),

              const SizedBox(height: 24),

              _sectionHeader(
                'Management',
                'Quick access to hospital modules',
              ),

              const SizedBox(height: 12),

              _buildManagementGrid(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeCard() {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.fromLTRB(
        20,
        21,
        20,
        20,
      ),

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            primary,
            secondary,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),

        borderRadius:
        BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color: primary.withOpacity(0.20),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Stack(
        children: [
          Positioned(
            right: -25,
            top: -30,

            child: Container(
              width: 150,
              height: 150,

              decoration: BoxDecoration(
                color:
                Colors.white.withOpacity(0.06),
                shape: BoxShape.circle,
              ),
            ),
          ),

          Positioned(
            right: 25,
            bottom: -55,

            child: Icon(
              Icons.add,
              size: 160,
              color:
              Colors.white.withOpacity(0.05),
            ),
          ),

          Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [
              Container(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),

                decoration: BoxDecoration(
                  color:
                  Colors.white.withOpacity(0.13),
                  borderRadius:
                  BorderRadius.circular(20),
                ),

                child: const Text(
                  'HOSPITAL PORTAL',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Welcome to',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 2),

              const Text(
                'Hospital Management',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Text(
                'System',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Smart Healthcare, Better Tomorrow',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Created by Sajjad',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 18),

              Row(
                children: [
                  Container(
                    width: 23,
                    height: 23,

                    decoration: BoxDecoration(
                      color:
                      Colors.white.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.auto_awesome,
                      color: Colors.white,
                      size: 13,
                    ),
                  ),

                  const SizedBox(width: 8),

                  Expanded(
                    child: Text(
                      _typingText,
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),

                  Container(
                    width: 35,
                    height: 3,

                    decoration: BoxDecoration(
                      color:
                      Colors.white.withOpacity(0.30),
                      borderRadius:
                      BorderRadius.circular(10),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(
      String title,
      String subtitle,
      ) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF111827),
                ),
              ),

              const SizedBox(height: 2),

              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),

        Text(
          'Today',
          style: TextStyle(
            color: primary,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildOverviewGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,

      physics:
      const NeverScrollableScrollPhysics(),

      crossAxisSpacing: 11,
      mainAxisSpacing: 11,

      childAspectRatio: 1.55,

      children: [
        _overviewCard(
          icon: Icons.people_outline,
          title: 'Total Patients',
          value: '245',
          change: '+12 today',
          color: secondary,
        ),

        _overviewCard(
          icon:
          Icons.medical_services_outlined,
          title: 'Total Doctors',
          value: '32',
          change: '+2 today',
          color: primary,
        ),

        _overviewCard(
          icon:
          Icons.calendar_month_outlined,
          title: 'Appointments',
          value: '68',
          change: '+7 today',
          color:
          const Color(0xFFF59E0B),
        ),

        _overviewCard(
          icon:
          Icons.account_balance_wallet_outlined,
          title: 'Revenue Today',
          value: '৳5,480',
          change: '+8.5%',
          color:
          const Color(0xFF16A34A),
        ),
      ],
    );
  }

  Widget _overviewCard({
    required IconData icon,
    required String title,
    required String value,
    required String change,
    required Color color,
  }) {
    return Container(
      padding:
      const EdgeInsets.all(13),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(18),

        border: Border.all(
          color: Colors.grey.shade200,
        ),

        boxShadow: [
          BoxShadow(
            color:
            Colors.black.withOpacity(0.025),
            blurRadius: 8,
            offset:
            const Offset(0, 3),
          ),
        ],
      ),

      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,

            decoration: BoxDecoration(
              color:
              color.withOpacity(0.10),
              borderRadius:
              BorderRadius.circular(13),
            ),

            child: Icon(
              icon,
              color: color,
              size: 21,
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              mainAxisAlignment:
              MainAxisAlignment.center,

              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow:
                  TextOverflow.ellipsis,

                  style: TextStyle(
                    fontSize: 9,
                    color:
                    Colors.grey.shade600,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight:
                    FontWeight.bold,
                    color:
                    Color(0xFF111827),
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  change,
                  style: const TextStyle(
                    color:
                    Color(0xFF16A34A),
                    fontSize: 9,
                    fontWeight:
                    FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildManagementGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,

      physics:
      const NeverScrollableScrollPhysics(),

      crossAxisSpacing: 11,
      mainAxisSpacing: 11,

      childAspectRatio: 1.65,

      children: [
        _managementCard(
          title: 'Doctors',
          subtitle:
          'Manage medical staff',
          icon:
          Icons.medical_services_outlined,
          color: primary,

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                const DoctorListScreen(),
              ),
            );
          },
        ),

        _managementCard(
          title: 'Patients',
          subtitle:
          'Manage patient records',
          icon:
          Icons.people_outline,
          color: secondary,

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                const PatientListScreen(),
              ),
            );
          },
        ),

        _managementCard(
          title: 'Appointments',
          subtitle:
          'Track appointments',
          icon:
          Icons.calendar_month_outlined,
          color:
          const Color(0xFFF59E0B),

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                const AppointmentListScreen(),
              ),
            );
          },
        ),

        _managementCard(
          title: 'Billing',
          subtitle:
          'Payments & invoices',
          icon:
          Icons.receipt_long_outlined,
          color:
          const Color(0xFF16A34A),

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                const BillingListScreen(),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _managementCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,

      borderRadius:
      BorderRadius.circular(18),

      child: InkWell(
        onTap: onTap,

        borderRadius:
        BorderRadius.circular(18),

        child: Container(
          padding:
          const EdgeInsets.all(14),

          decoration: BoxDecoration(
            borderRadius:
            BorderRadius.circular(18),

            border: Border.all(
              color:
              Colors.grey.shade200,
            ),
          ),

          child: Row(
            children: [
              Container(
                width: 43,
                height: 43,

                decoration: BoxDecoration(
                  color:
                  color.withOpacity(0.10),
                  borderRadius:
                  BorderRadius.circular(13),
                ),

                child: Icon(
                  icon,
                  color: color,
                  size: 22,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [
                    Text(
                      title,
                      style:
                      const TextStyle(
                        fontSize: 14,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,

                      style: TextStyle(
                        fontSize: 9,
                        color:
                        Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),

              Icon(
                Icons.chevron_right,
                size: 18,
                color:
                Colors.grey.shade400,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showNotifications(
      BuildContext context,
      ) {
    showModalBottomSheet(
      context: context,
      backgroundColor:
      Colors.transparent,

      builder: (context) {
        return Container(
          padding:
          const EdgeInsets.fromLTRB(
            20,
            14,
            20,
            25,
          ),

          decoration:
          const BoxDecoration(
            color: Colors.white,

            borderRadius:
            BorderRadius.vertical(
              top: Radius.circular(25),
            ),
          ),

          child: Column(
            mainAxisSize:
            MainAxisSize.min,

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,

                  decoration:
                  BoxDecoration(
                    color:
                    Colors.grey.shade300,
                    borderRadius:
                    BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              const Text(
                'Notifications',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              _notification(
                Icons.warning_amber_outlined,
                '3 critical patients',
                'Require attention',
                const Color(0xFFDC2626),
              ),

              _notification(
                Icons.payments_outlined,
                '5 unpaid bills',
                'Payment review required',
                const Color(0xFFF59E0B),
              ),

              _notification(
                Icons.calendar_today_outlined,
                '68 appointments',
                'Scheduled for today',
                primary,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _notification(
      IconData icon,
      String title,
      String subtitle,
      Color color,
      ) {
    return Padding(
      padding:
      const EdgeInsets.only(
        bottom: 12,
      ),

      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,

            decoration: BoxDecoration(
              color:
              color.withOpacity(0.10),
              borderRadius:
              BorderRadius.circular(12),
            ),

            child: Icon(
              icon,
              color: color,
              size: 20,
            ),
          ),

          const SizedBox(width: 11),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [
                Text(
                  title,
                  style:
                  const TextStyle(
                    fontSize: 12,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 10,
                    color:
                    Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
