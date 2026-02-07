class PatientSuccessModel {
  final bool status;
  final String message;
  final List<Patient> patient;

  PatientSuccessModel({
    required this.status,
    required this.message,
    required this.patient,
  });

  factory PatientSuccessModel.fromJson(Map<String, dynamic> json) => PatientSuccessModel(
    status: json['status'] ?? false,
    message: json['message'] ?? '',
    patient: List<Patient>.from(
        (json['patient'] ?? []).map((x) => Patient.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    'message': message,
    'patient': List<dynamic>.from(patient.map((x) => x.toJson())),
  };
}

class Patient {
  final int id;
  final List<PatientDetail> patientdetailsSet;
  final Branch branch;
  final String user;
  final String payment;
  final String name;
  final String phone;
  final String address;
  final dynamic price;
  final int totalAmount;
  final int discountAmount;
  final int advanceAmount;
  final int balanceAmount;
  final DateTime dateNdTime;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  Patient({
    required this.id,
    required this.patientdetailsSet,
    required this.branch,
    required this.user,
    required this.payment,
    required this.name,
    required this.phone,
    required this.address,
    required this.price,
    required this.totalAmount,
    required this.discountAmount,
    required this.advanceAmount,
    required this.balanceAmount,
    required this.dateNdTime,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Patient.fromJson(Map<String, dynamic> json) => Patient(
    id: json['id'] ?? 0,
    patientdetailsSet: List<PatientDetail>.from(
      (json['patientdetails_set'] ?? []).map((x) => PatientDetail.fromJson(x)),
    ),
    branch: Branch.fromJson(json['branch'] ?? {}),
    user: json['user']?.toString() ?? '',
    payment: json['payment']?.toString() ?? '',
    name: json['name']?.toString() ?? '',
    phone: json['phone']?.toString() ?? '',
    address: json['address']?.toString() ?? '',
    price: json['price'],
    totalAmount: json['total_amount'] ?? 0,
    discountAmount: json['discount_amount'] ?? 0,
    advanceAmount: json['advance_amount'] ?? 0,
    balanceAmount: json['balance_amount'] ?? 0,
    dateNdTime: DateTime.tryParse(json['date_nd_time']?.toString() ?? '') ?? DateTime.now(),
    isActive: json['is_active'] ?? false,
    createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '') ?? DateTime.now(),
    updatedAt: DateTime.tryParse(json['updated_at']?.toString() ?? '') ?? DateTime.now(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'patientdetails_set': List<dynamic>.from(patientdetailsSet.map((x) => x.toJson())),
    'branch': branch.toJson(),
    'user': user,
    'payment': payment,
    'name': name,
    'phone': phone,
    'address': address,
    'price': price,
    'total_amount': totalAmount,
    'discount_amount': discountAmount,
    'advance_amount': advanceAmount,
    'balance_amount': balanceAmount,
    'date_nd_time': dateNdTime.toIso8601String(),
    'is_active': isActive,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };
}

class PatientDetail {
  final int id;
  final String male;
  final String female;
  final int patient;
  final int? treatment;
  final String? treatmentName;

  PatientDetail({
    required this.id,
    required this.male,
    required this.female,
    required this.patient,
    this.treatment,
    this.treatmentName,
  });

  factory PatientDetail.fromJson(Map<String, dynamic> json) => PatientDetail(
    id: json['id'] ?? 0,
    male: json['male']?.toString() ?? '0',
    female: json['female']?.toString() ?? '0',
    patient: json['patient'] ?? 0,
    treatment: json['treatment'],
    treatmentName: json['treatment_name']?.toString(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'male': male,
    'female': female,
    'patient': patient,
    'treatment': treatment,
    'treatment_name': treatmentName,
  };
}

class Branch {
  final int id;
  final String name;
  final int patientsCount;
  final String location;
  final String phone;
  final String mail;
  final String address;
  final String gst;
  final bool isActive;

  Branch({
    required this.id,
    required this.name,
    required this.patientsCount,
    required this.location,
    required this.phone,
    required this.mail,
    required this.address,
    required this.gst,
    required this.isActive,
  });

  factory Branch.fromJson(Map<String, dynamic> json) => Branch(
    id: json['id'] ?? 0,
    name: json['name']?.toString() ?? '',
    patientsCount: json['patients_count'] ?? 0,
    location: json['location']?.toString() ?? '',
    phone: json['phone']?.toString() ?? '',
    mail: json['mail']?.toString() ?? '',
    address: json['address']?.toString() ?? '',
    gst: json['gst']?.toString() ?? '',
    isActive: json['is_active'] ?? false,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'patients_count': patientsCount,
    'location': location,
    'phone': phone,
    'mail': mail,
    'address': address,
    'gst': gst,
    'is_active': isActive,
  };
}