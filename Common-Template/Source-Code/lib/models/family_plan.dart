class FamilyMember {
  const FamilyMember({
    required this.id,
    required this.name,
    required this.relation,
    required this.phone,
  });

  final String id;
  final String name;
  final String relation;
  final String phone;

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'relation': relation,
        'phone': phone,
      };

  factory FamilyMember.fromMap(Map<String, dynamic> map) => FamilyMember(
        id: map['id'] as String? ?? '',
        name: map['name'] as String? ?? '',
        relation: map['relation'] as String? ?? 'Member',
        phone: map['phone'] as String? ?? '',
      );
}

class MeetingPoint {
  const MeetingPoint({
    required this.id,
    required this.label,
    required this.address,
  });

  final String id;
  final String label;
  final String address;

  Map<String, dynamic> toMap() => {
        'id': id,
        'label': label,
        'address': address,
      };

  factory MeetingPoint.fromMap(Map<String, dynamic> map) => MeetingPoint(
        id: map['id'] as String? ?? '',
        label: map['label'] as String? ?? '',
        address: map['address'] as String? ?? '',
      );
}

class FamilyPlan {
  const FamilyPlan({
    required this.members,
    required this.meetingPoints,
    required this.communicationPlan,
    this.outOfAreaContact = '',
  });

  final List<FamilyMember> members;
  final List<MeetingPoint> meetingPoints;
  final String communicationPlan;
  final String outOfAreaContact;

  Map<String, dynamic> toMap() => {
        'members': members.map((m) => m.toMap()).toList(),
        'meetingPoints': meetingPoints.map((p) => p.toMap()).toList(),
        'communicationPlan': communicationPlan,
        'outOfAreaContact': outOfAreaContact,
      };

  factory FamilyPlan.fromMap(Map<String, dynamic> map) {
    final membersRaw = (map['members'] as List<dynamic>?) ?? const [];
    final pointsRaw = (map['meetingPoints'] as List<dynamic>?) ?? const [];
    return FamilyPlan(
      members: membersRaw
          .map((e) => FamilyMember.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList(),
      meetingPoints: pointsRaw
          .map((e) => MeetingPoint.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList(),
      communicationPlan: map['communicationPlan'] as String? ?? '',
      outOfAreaContact: map['outOfAreaContact'] as String? ?? '',
    );
  }

  static const FamilyPlan defaults = FamilyPlan(
    members: [
      FamilyMember(
        id: 'm1',
        name: 'Primary Household Contact',
        relation: 'Family',
        phone: '+91 98765 43210',
      ),
    ],
    meetingPoints: [
      MeetingPoint(
        id: 'p1',
        label: 'Primary Safe Spot',
        address: 'Neighborhood Community Center',
      ),
      MeetingPoint(
        id: 'p2',
        label: 'Backup Evacuation Spot',
        address: 'District High School Ground',
      ),
    ],
    communicationPlan:
        'Use SMS check-ins first to conserve battery and keep voice lines open.',
    outOfAreaContact: 'Out-of-city relative: +91 91234 56789',
  );
}
