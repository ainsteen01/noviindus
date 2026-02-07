class BranchSuccessResponse {
  final bool status;
  final String message;
  final List<Branch> branches;

  BranchSuccessResponse({
    required this.status,
    required this.message,
    required this.branches,
  });

  factory BranchSuccessResponse.fromJson(Map<String, dynamic> json) {
    return BranchSuccessResponse(
      status: json['status'] as bool,
      message: json['message'] as String,
      branches: (json['branches'] as List<dynamic>)
          .map((branch) => Branch.fromJson(branch as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'branches': branches.map((branch) => branch.toJson()).toList(),
    };
  }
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

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'] as int,
      name: json['name'] as String,
      patientsCount: json['patients_count'] as int,
      location: json['location'] as String,
      phone: json['phone'] as String,
      mail: json['mail'] as String,
      address: json['address'] as String,
      gst: json['gst'] as String,
      isActive: json['is_active'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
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
}