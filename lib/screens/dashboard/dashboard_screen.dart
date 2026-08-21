import 'package:flutter/material.dart';
import '../../widgets/dashboard_card.dart';
import '../doctor/doctor_list_screen.dart';
import '../patient/patient_list_screen.dart';
import '../appointment/appointment_list_screen.dart';
import '../billings/billing_list_screen.dart';


class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hospital Management"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          children: [
            DashboardCard(
              title: "Doctors",
              icon: Icons.medical_services,
              color: Colors.blue,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DoctorListScreen(),
                  ),
                );
              },
            ),
            DashboardCard(
              title: "Patients",
              icon: Icons.people,
              color: Colors.green,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PatientListScreen(),
                  ),
                );
              },
            ),
            DashboardCard(
              title: "Appointments",
              icon: Icons.calendar_month,
              color: Colors.orange,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AppointmentListScreen(),
                  ),
                );
              },
            ),

            DashboardCard(
              title: "Billing",
              icon: Icons.receipt_long,
              color: Colors.purple,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BillingListScreen(),
                  ),
                );
              },
            ),



          ],
        ),
      ),
    );
  }
}