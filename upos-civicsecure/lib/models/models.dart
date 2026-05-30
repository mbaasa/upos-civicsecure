import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String name;
  final String email;
  final String phone;
  final String role;
  final String? profileImageUrl;
  final String? stationId;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? lastLogin;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    this.profileImageUrl,
    this.stationId,
    this.isActive = true,
    required this.createdAt,
    this.lastLogin,
  });

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'] ?? '',
      role: data['role'] ?? 'citizen',
      profileImageUrl: data['profileImageUrl'],
      stationId: data['stationId'],
      isActive: data['isActive'] ?? true,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      lastLogin: data['lastLogin'] != null
          ? (data['lastLogin'] as Timestamp).toDate()
          : null,
    );
  }

  Map<String, dynamic> toFirestore() => {
    'name': name,
    'email': email,
    'phone': phone,
    'role': role,
    'profileImageUrl': profileImageUrl,
    'stationId': stationId,
    'isActive': isActive,
    'createdAt': Timestamp.fromDate(createdAt),
    'lastLogin': lastLogin != null ? Timestamp.fromDate(lastLogin!) : null,
  };

  UserModel copyWith({
    String? name,
    String? email,
    String? phone,
    String? profileImageUrl,
    String? stationId,
    bool? isActive,
    DateTime? lastLogin,
  }) =>
      UserModel(
        uid: uid,
        name: name ?? this.name,
        email: email ?? this.email,
        phone: phone ?? this.phone,
        role: role,
        profileImageUrl: profileImageUrl ?? this.profileImageUrl,
        stationId: stationId ?? this.stationId,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt,
        lastLogin: lastLogin ?? this.lastLogin,
      );
}

class IncidentModel {
  final String id;
  final String caseId;
  final String title;
  final String description;
  final String category;
  final String urgency;
  final String status;
  final double? latitude;
  final double? longitude;
  final String? locationAddress;
  final List<String> evidenceUrls;
  final bool isAnonymous;
  final String? reporterId;
  final String? reporterName;
  final String? assignedOfficerId;
  final String? assignedOfficerName;
  final String? stationId;
  final List<StatusUpdate> timeline;
  final String? officerNotes;
  final DateTime createdAt;
  final DateTime updatedAt;

  IncidentModel({
    required this.id,
    required this.caseId,
    required this.title,
    required this.description,
    required this.category,
    required this.urgency,
    required this.status,
    this.latitude,
    this.longitude,
    this.locationAddress,
    this.evidenceUrls = const [],
    this.isAnonymous = false,
    this.reporterId,
    this.reporterName,
    this.assignedOfficerId,
    this.assignedOfficerName,
    this.stationId,
    this.timeline = const [],
    this.officerNotes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory IncidentModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return IncidentModel(
      id: doc.id,
      caseId: data['caseId'] ?? '',
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      category: data['category'] ?? '',
      urgency: data['urgency'] ?? 'Medium',
      status: data['status'] ?? 'Submitted',
      latitude: data['latitude']?.toDouble(),
      longitude: data['longitude']?.toDouble(),
      locationAddress: data['locationAddress'],
      evidenceUrls: List<String>.from(data['evidenceUrls'] ?? []),
      isAnonymous: data['isAnonymous'] ?? false,
      reporterId: data['reporterId'],
      reporterName: data['reporterName'],
      assignedOfficerId: data['assignedOfficerId'],
      assignedOfficerName: data['assignedOfficerName'],
      stationId: data['stationId'],
      timeline: (data['timeline'] as List<dynamic>? ?? [])
          .map((e) => StatusUpdate.fromMap(e))
          .toList(),
      officerNotes: data['officerNotes'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() => {
    'caseId': caseId,
    'title': title,
    'description': description,
    'category': category,
    'urgency': urgency,
    'status': status,
    'latitude': latitude,
    'longitude': longitude,
    'locationAddress': locationAddress,
    'evidenceUrls': evidenceUrls,
    'isAnonymous': isAnonymous,
    'reporterId': reporterId,
    'reporterName': reporterName,
    'assignedOfficerId': assignedOfficerId,
    'assignedOfficerName': assignedOfficerName,
    'stationId': stationId,
    'timeline': timeline.map((e) => e.toMap()).toList(),
    'officerNotes': officerNotes,
    'createdAt': Timestamp.fromDate(createdAt),
    'updatedAt': Timestamp.fromDate(updatedAt),
  };
}

class StatusUpdate {
  final String status;
  final String description;
  final String updatedBy;
  final DateTime timestamp;

  StatusUpdate({
    required this.status,
    required this.description,
    required this.updatedBy,
    required this.timestamp,
  });

  factory StatusUpdate.fromMap(Map<String, dynamic> map) => StatusUpdate(
    status: map['status'] ?? '',
    description: map['description'] ?? '',
    updatedBy: map['updatedBy'] ?? '',
    timestamp: (map['timestamp'] as Timestamp).toDate(),
  );

  Map<String, dynamic> toMap() => {
    'status': status,
    'description': description,
    'updatedBy': updatedBy,
    'timestamp': Timestamp.fromDate(timestamp),
  };
}

class AppointmentModel {
  final String id;
  final String bookingRef;
  final String userId;
  final String userName;
  final String serviceType;
  final String stationId;
  final String stationName;
  final DateTime preferredDate;
  final String preferredTime;
  final String status;
  final String? notes;
  final DateTime createdAt;

  AppointmentModel({
    required this.id,
    required this.bookingRef,
    required this.userId,
    required this.userName,
    required this.serviceType,
    required this.stationId,
    required this.stationName,
    required this.preferredDate,
    required this.preferredTime,
    required this.status,
    this.notes,
    required this.createdAt,
  });

  factory AppointmentModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AppointmentModel(
      id: doc.id,
      bookingRef: data['bookingRef'] ?? '',
      userId: data['userId'] ?? '',
      userName: data['userName'] ?? '',
      serviceType: data['serviceType'] ?? '',
      stationId: data['stationId'] ?? '',
      stationName: data['stationName'] ?? '',
      preferredDate: (data['preferredDate'] as Timestamp).toDate(),
      preferredTime: data['preferredTime'] ?? '',
      status: data['status'] ?? 'Pending',
      notes: data['notes'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() => {
    'bookingRef': bookingRef,
    'userId': userId,
    'userName': userName,
    'serviceType': serviceType,
    'stationId': stationId,
    'stationName': stationName,
    'preferredDate': Timestamp.fromDate(preferredDate),
    'preferredTime': preferredTime,
    'status': status,
    'notes': notes,
    'createdAt': Timestamp.fromDate(createdAt),
  };
}

class StationModel {
  final String id;
  final String name;
  final String address;
  final String phone;
  final double latitude;
  final double longitude;
  final String operationalHours;
  final String officerInCharge;
  final List<String> services;
  final bool isActive;

  StationModel({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
    required this.latitude,
    required this.longitude,
    required this.operationalHours,
    required this.officerInCharge,
    required this.services,
    this.isActive = true,
  });

  factory StationModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return StationModel(
      id: doc.id,
      name: data['name'] ?? '',
      address: data['address'] ?? '',
      phone: data['phone'] ?? '',
      latitude: data['latitude']?.toDouble() ?? 0.0,
      longitude: data['longitude']?.toDouble() ?? 0.0,
      operationalHours: data['operationalHours'] ?? '24/7',
      officerInCharge: data['officerInCharge'] ?? '',
      services: List<String>.from(data['services'] ?? []),
      isActive: data['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toFirestore() => {
    'name': name,
    'address': address,
    'phone': phone,
    'latitude': latitude,
    'longitude': longitude,
    'operationalHours': operationalHours,
    'officerInCharge': officerInCharge,
    'services': services,
    'isActive': isActive,
  };
}

class AlertModel {
  final String id;
  final String title;
  final String body;
  final String type;
  final bool isUrgent;
  final String? imageUrl;
  final DateTime createdAt;
  final DateTime? expiresAt;

  AlertModel({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    this.isUrgent = false,
    this.imageUrl,
    required this.createdAt,
    this.expiresAt,
  });

  factory AlertModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AlertModel(
      id: doc.id,
      title: data['title'] ?? '',
      body: data['body'] ?? '',
      type: data['type'] ?? 'security',
      isUrgent: data['isUrgent'] ?? false,
      imageUrl: data['imageUrl'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      expiresAt: data['expiresAt'] != null
          ? (data['expiresAt'] as Timestamp).toDate()
          : null,
    );
  }

  Map<String, dynamic> toFirestore() => {
    'title': title,
    'body': body,
    'type': type,
    'isUrgent': isUrgent,
    'imageUrl': imageUrl,
    'createdAt': Timestamp.fromDate(createdAt),
    'expiresAt': expiresAt != null ? Timestamp.fromDate(expiresAt!) : null,
  };
}
