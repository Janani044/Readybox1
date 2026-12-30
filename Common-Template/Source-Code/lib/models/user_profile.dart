class UserProfile {
  const UserProfile({
    required this.uid,
    required this.fullName,
    required this.email,
    this.phone = '',
    this.photoUrl = '',
    this.bloodGroup = '',
    this.allergies = '',
    this.medicalNotes = '',
    this.emergencyContactName = '',
    this.emergencyContactPhone = '',
  });

  final String uid;
  final String fullName;
  final String email;
  final String phone;
  final String photoUrl;
  final String bloodGroup;
  final String allergies;
  final String medicalNotes;
  final String emergencyContactName;
  final String emergencyContactPhone;

  String get initials {
    final parts = fullName.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return 'RB';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  UserProfile copyWith({
    String? fullName,
    String? email,
    String? phone,
    String? photoUrl,
    String? bloodGroup,
    String? allergies,
    String? medicalNotes,
    String? emergencyContactName,
    String? emergencyContactPhone,
  }) =>
      UserProfile(
        uid: uid,
        fullName: fullName ?? this.fullName,
        email: email ?? this.email,
        phone: phone ?? this.phone,
        photoUrl: photoUrl ?? this.photoUrl,
        bloodGroup: bloodGroup ?? this.bloodGroup,
        allergies: allergies ?? this.allergies,
        medicalNotes: medicalNotes ?? this.medicalNotes,
        emergencyContactName: emergencyContactName ?? this.emergencyContactName,
        emergencyContactPhone:
            emergencyContactPhone ?? this.emergencyContactPhone,
      );

  Map<String, dynamic> toMap() => {
        'uid': uid,
        'fullName': fullName,
        'email': email,
        'phone': phone,
        'photoUrl': photoUrl,
        'bloodGroup': bloodGroup,
        'allergies': allergies,
        'medicalNotes': medicalNotes,
        'emergencyContactName': emergencyContactName,
        'emergencyContactPhone': emergencyContactPhone,
      };

  factory UserProfile.fromMap(Map<String, dynamic> map) => UserProfile(
        uid: map['uid'] as String? ?? '',
        fullName: map['fullName'] as String? ?? 'ReadyBox User',
        email: map['email'] as String? ?? '',
        phone: map['phone'] as String? ?? '',
        photoUrl: map['photoUrl'] as String? ?? '',
        bloodGroup: map['bloodGroup'] as String? ?? '',
        allergies: map['allergies'] as String? ?? '',
        medicalNotes: map['medicalNotes'] as String? ?? '',
        emergencyContactName: map['emergencyContactName'] as String? ?? '',
        emergencyContactPhone: map['emergencyContactPhone'] as String? ?? '',
      );

  static const UserProfile demo = UserProfile(
    uid: 'demo_user',
    fullName: 'Janani',
    email: 'janani@readybox.app',
    phone: '+91 98765 43210',
    bloodGroup: 'O+',
    allergies: 'None reported',
    emergencyContactName: 'Primary Family Contact',
    emergencyContactPhone: '+91 91234 56789',
  );
}
