class DoctorModel {
  final int doctorId;
  final String firstName;
  final String lastName;
  final String fullName;
  final String email;
  final String phone;
  final String specialty;
  final String specialization;
  final String qualification;
  final int? yearsOfExperience;
  final double consultationFee;
  final String bio;
  final String consultingHours;
  final String availableDays;
  final String? startTime;
  final String? endTime;
  final bool isActive;
  final DateTime? createdDate;

  DoctorModel({
    required this.doctorId,
    required this.firstName,
    required this.lastName,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.specialty,
    required this.specialization,
    required this.qualification,
    required this.yearsOfExperience,
    required this.consultationFee,
    required this.bio,
    required this.consultingHours,
    required this.availableDays,
    required this.startTime,
    required this.endTime,
    required this.isActive,
    required this.createdDate,
  });

  factory DoctorModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return DoctorModel(
      doctorId: json['doctorId'] ?? 0,
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      specialty: json['specialty'] ?? '',
      specialization: json['specialization'] ?? '',
      qualification: json['qualification'] ?? '',
      yearsOfExperience:
      json['yearsOfExperience'],
      consultationFee:
      (json['consultationFee'] ?? 0).toDouble(),
      bio: json['bio'] ?? '',
      consultingHours:
      json['consultingHours'] ?? '',
      availableDays:
      json['availableDays'] ?? '',
      startTime: json['startTime'],
      endTime: json['endTime'],
      isActive: json['isActive'] ?? false,
      createdDate: json['createdDate'] == null
          ? null
          : DateTime.tryParse(
        json['createdDate'].toString(),
      ),
    );
  }
}