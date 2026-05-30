class AppConstants {
  static const String appName = 'UPOS';
  static const String appTagline = 'Uganda Police Operations System';
  static const String appVersion = '1.0.0';

  static const String usersCollection = 'users';
  static const String incidentsCollection = 'incidents';
  static const String appointmentsCollection = 'appointments';
  static const String stationsCollection = 'stations';
  static const String alertsCollection = 'alerts';
  static const String auditLogsCollection = 'audit_logs';

  static const String roleCitizen = 'citizen';
  static const String roleOfficer = 'officer';
  static const String roleStationAdmin = 'station_admin';
  static const String roleSuperAdmin = 'super_admin';

  static const List<String> incidentCategories = [
    'Theft',
    'Assault',
    'Domestic Violence',
    'Accident',
    'Corruption',
    'Suspicious Activity',
    'Missing Person',
    'Cybercrime',
    'Emergency',
    'Other',
  ];

  static const String statusSubmitted = 'Submitted';
  static const String statusUnderReview = 'Under Review';
  static const String statusAssigned = 'Assigned';
  static const String statusInvestigating = 'Investigation Ongoing';
  static const String statusResolved = 'Resolved';
  static const String statusClosed = 'Closed';

  static const List<String> incidentStatuses = [
    statusSubmitted,
    statusUnderReview,
    statusAssigned,
    statusInvestigating,
    statusResolved,
    statusClosed,
  ];

  static const String urgencyLow = 'Low';
  static const String urgencyMedium = 'Medium';
  static const String urgencyHigh = 'High';
  static const String urgencyEmergency = 'Emergency';

  static const List<String> appointmentServices = [
    'Police Letter Request',
    'Statement Recording',
    'Complaint Filing',
    'Documentation Services',
    'General Inquiry',
    'Lost Property Report',
    'Witness Interview',
  ];

  static const List<Map<String, String>> emergencyContacts = [
    {'name': 'Uganda Police Force', 'number': '999'},
    {'name': 'Emergency Hotline', 'number': '112'},
    {'name': 'Ambulance Service', 'number': '0800100066'},
    {'name': 'Fire Brigade', 'number': '0800199'},
    {'name': 'Red Cross Uganda', 'number': '0800199006'},
    {'name': 'CIID Hotline', 'number': '0800199002'},
  ];

  static const String caseIdPrefix = 'CPS';
  static const String incidentEvidencePath = 'incidents/evidence';
}
