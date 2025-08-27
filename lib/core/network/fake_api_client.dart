import 'dart:async';
import 'dart:math';
import '../data/models/institution.dart';
import '../data/models/doctor.dart';
import '../data/models/patient.dart';
import '../data/models/appointment_request.dart';
import '../data/models/department.dart';
import '../data/models/service.dart';
import '../data/models/region.dart';

class FakeApiClient {
  static final FakeApiClient _instance = FakeApiClient._internal();
  factory FakeApiClient() => _instance;
  FakeApiClient._internal();

  // Mock data storage
  final List<Institution> _institutions = [];
  final List<Doctor> _doctors = [];
  final List<Patient> _patients = [];
  final List<AppointmentRequest> _appointments = [];
  final Random _random = Random();

  // Initialize mock data
  void initializeMockData() {
    _generateMockInstitutions();
    _generateMockDoctors();
    _generateMockPatients();
  }

  // Institutions
  Future<List<Institution>> getInstitutions({
    int? page,
    int? limit,
    String? type,
    String? ownership,
    String? region,
    double? minRating,
    String? search,
  }) async {
    await _simulateNetworkDelay();
    
    List<Institution> filtered = List.from(_institutions);
    
    if (type != null) {
      filtered = filtered.where((i) => i.type.name == type).toList();
    }
    
    if (ownership != null) {
      filtered = filtered.where((i) => i.ownership.name == ownership).toList();
    }
    
    if (region != null) {
      filtered = filtered.where((i) => i.region.name == region).toList();
    }
    
    if (minRating != null) {
      filtered = filtered.where((i) => i.rating >= minRating).toList();
    }
    
    if (search != null && search.isNotEmpty) {
      filtered = filtered.where((i) => 
        i.name.toLowerCase().contains(search.toLowerCase()) ||
        i.address.toLowerCase().contains(search.toLowerCase())
      ).toList();
    }
    
    // Pagination
    final startIndex = (page ?? 0) * (limit ?? 10);
    final endIndex = startIndex + (limit ?? 10);
    
    if (startIndex >= filtered.length) return [];
    
    return filtered.sublist(
      startIndex,
      endIndex > filtered.length ? filtered.length : endIndex,
    );
  }

  Future<Institution> getInstitution(String id) async {
    await _simulateNetworkDelay();
    return _institutions.firstWhere((i) => i.id == id);
  }

  Future<List<Institution>> getTopInstitutions() async {
    await _simulateNetworkDelay();
    return _institutions.where((i) => i.isTop).toList();
  }

  // Doctors
  Future<List<Doctor>> getDoctors({
    int? page,
    int? limit,
    String? institutionId,
    String? specialization,
    double? minRating,
    String? search,
  }) async {
    await _simulateNetworkDelay();
    
    List<Doctor> filtered = List.from(_doctors);
    
    if (institutionId != null) {
      filtered = filtered.where((d) => d.institutionId == institutionId).toList();
    }
    
    if (specialization != null) {
      filtered = filtered.where((d) => 
        d.specialization.toLowerCase().contains(specialization.toLowerCase())
      ).toList();
    }
    
    if (minRating != null) {
      filtered = filtered.where((d) => d.rating >= minRating).toList();
    }
    
    if (search != null && search.isNotEmpty) {
      filtered = filtered.where((d) => 
        d.name.toLowerCase().contains(search.toLowerCase()) ||
        d.specialization.toLowerCase().contains(search.toLowerCase())
      ).toList();
    }
    
    // Pagination
    final startIndex = (page ?? 0) * (limit ?? 10);
    final endIndex = startIndex + (limit ?? 10);
    
    if (startIndex >= filtered.length) return [];
    
    return filtered.sublist(
      startIndex,
      endIndex > filtered.length ? filtered.length : endIndex,
    );
  }

  Future<Doctor> getDoctor(String id) async {
    await _simulateNetworkDelay();
    return _doctors.firstWhere((d) => d.id == id);
  }

  Future<List<Doctor>> getTopDoctors() async {
    await _simulateNetworkDelay();
    return _doctors.where((d) => d.rating >= 4.5).toList();
  }

  // Appointments
  Future<AppointmentRequest> createAppointment(AppointmentRequest request) async {
    await _simulateNetworkDelay();
    
    final newAppointment = request.copyWith(
      id: _generateId(),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    
    _appointments.add(newAppointment);
    
    // Simulate doctor response after some time
    Timer(const Duration(seconds: 5), () {
      _simulateDoctorResponse(newAppointment.id);
    });
    
    return newAppointment;
  }

  Future<List<AppointmentRequest>> getAppointments({
    String? patientId,
    String? doctorId,
    String? status,
  }) async {
    await _simulateNetworkDelay();
    
    List<AppointmentRequest> filtered = List.from(_appointments);
    
    if (patientId != null) {
      filtered = filtered.where((a) => a.patientId == patientId).toList();
    }
    
    if (doctorId != null) {
      filtered = filtered.where((a) => a.doctorId == doctorId).toList();
    }
    
    if (status != null) {
      filtered = filtered.where((a) => a.status.name == status).toList();
    }
    
    return filtered;
  }

  Future<AppointmentRequest> getAppointment(String id) async {
    await _simulateNetworkDelay();
    return _appointments.firstWhere((a) => a.id == id);
  }

  Future<AppointmentRequest> updateAppointment(String id, AppointmentRequest request) async {
    await _simulateNetworkDelay();
    
    final index = _appointments.indexWhere((a) => a.id == id);
    if (index == -1) throw Exception('Appointment not found');
    
    final updatedAppointment = request.copyWith(updatedAt: DateTime.now());
    _appointments[index] = updatedAppointment;
    
    return updatedAppointment;
  }

  // Patients
  Future<Patient> createPatient(Patient patient) async {
    await _simulateNetworkDelay();
    
    final newPatient = patient.copyWith(id: _generateId());
    _patients.add(newPatient);
    
    return newPatient;
  }

  Future<Patient> getPatient(String id) async {
    await _simulateNetworkDelay();
    return _patients.firstWhere((p) => p.id == id);
  }

  Future<Patient> updatePatient(String id, Patient patient) async {
    await _simulateNetworkDelay();
    
    final index = _patients.indexWhere((p) => p.id == id);
    if (index == -1) throw Exception('Patient not found');
    
    _patients[index] = patient;
    return patient;
  }

  // Helper methods
  Future<void> _simulateNetworkDelay() async {
    await Future.delayed(Duration(milliseconds: 500 + _random.nextInt(1000)));
  }

  String _generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString() + _random.nextInt(1000).toString();
  }

  void _simulateDoctorResponse(String appointmentId) {
    final index = _appointments.indexWhere((a) => a.id == appointmentId);
    if (index == -1) return;
    
    final appointment = _appointments[index];
    final isAccepted = _random.nextBool();
    
    _appointments[index] = appointment.copyWith(
      status: isAccepted ? AppointmentStatus.accepted : AppointmentStatus.rejected,
      updatedAt: DateTime.now(),
    );
  }

  void _generateMockInstitutions() {
    final departments = [
      const Department(id: '1', name: 'Cardiology'),
      const Department(id: '2', name: 'Neurology'),
      const Department(id: '3', name: 'Orthopedics'),
      const Department(id: '4', name: 'Pediatrics'),
      const Department(id: '5', name: 'Emergency Medicine'),
    ];

    final services = [
      const Service(id: '1', name: 'General Consultation', priceMin: 50, priceMax: 100),
      const Service(id: '2', name: 'Specialist Consultation', priceMin: 100, priceMax: 200),
      const Service(id: '3', name: 'Laboratory Tests', priceMin: 30, priceMax: 150),
      const Service(id: '4', name: 'Imaging', priceMin: 80, priceMax: 300),
    ];

    _institutions.addAll([
      Institution(
        id: '1',
        name: 'Republican Clinical Hospital',
        type: InstitutionType.hospital,
        ownership: OwnershipType.state,
        region: Region.dushanbe,
        address: 'Rudaki Avenue 139, Dushanbe',
        phone: '+992 48 702 1234',
        email: 'info@rch.tj',
        website: 'https://rch.tj',
        latitude: 38.5358,
        longitude: 68.7791,
        isTop: true,
        departments: departments,
        services: services,
        rating: 4.8,
        photos: [
          'https://via.placeholder.com/400x300/4CAF50/FFFFFF?text=Republican+Hospital',
          'https://via.placeholder.com/400x300/2196F3/FFFFFF?text=Hospital+Building',
        ],
        doctorsCount: 150,
        patientsServed: 50000,
        efficiency: 95.5,
      ),
      Institution(
        id: '2',
        name: 'Medical Center "Health"',
        type: InstitutionType.clinic,
        ownership: OwnershipType.private,
        region: Region.dushanbe,
        address: 'Ismoili Somoni 45, Dushanbe',
        phone: '+992 48 701 5678',
        email: 'contact@health.tj',
        website: 'https://health.tj',
        latitude: 38.5725,
        longitude: 68.7874,
        isTop: true,
        departments: departments.take(3).toList(),
        services: services.take(2).toList(),
        rating: 4.6,
        photos: [
          'https://via.placeholder.com/400x300/FF9800/FFFFFF?text=Health+Center',
        ],
        doctorsCount: 25,
        patientsServed: 15000,
        efficiency: 92.0,
      ),
      Institution(
        id: '3',
        name: 'Central Laboratory',
        type: InstitutionType.lab,
        ownership: OwnershipType.state,
        region: Region.dushanbe,
        address: 'Shamsi Street 12, Dushanbe',
        phone: '+992 48 700 9012',
        email: 'lab@central.tj',
        latitude: 38.5592,
        longitude: 68.7860,
        isTop: false,
        departments: [departments[4]],
        services: [services[2], services[3]],
        rating: 4.2,
        photos: [
          'https://via.placeholder.com/400x300/9C27B0/FFFFFF?text=Central+Lab',
        ],
        doctorsCount: 8,
        patientsServed: 8000,
        efficiency: 88.5,
      ),
    ]);
  }

  void _generateMockDoctors() {
    _doctors.addAll([
      Doctor(
        id: '1',
        institutionId: '1',
        name: 'Dr. Aziz Karimov',
        specialization: 'Cardiologist',
        experienceYears: 15,
        schedule: {
          'monday': ['09:00-12:00', '14:00-17:00'],
          'tuesday': ['09:00-12:00', '14:00-17:00'],
          'wednesday': ['09:00-12:00'],
          'thursday': ['09:00-12:00', '14:00-17:00'],
          'friday': ['09:00-12:00'],
        },
        rating: 4.9,
        reviewsCount: 245,
        photoUrl: 'https://via.placeholder.com/200x200/4CAF50/FFFFFF?text=Dr+Karimov',
        isAvailable: true,
        departments: [const Department(id: '1', name: 'Cardiology')],
      ),
      Doctor(
        id: '2',
        institutionId: '1',
        name: 'Dr. Malika Safarova',
        specialization: 'Neurologist',
        experienceYears: 12,
        schedule: {
          'monday': ['10:00-13:00', '15:00-18:00'],
          'tuesday': ['10:00-13:00'],
          'wednesday': ['10:00-13:00', '15:00-18:00'],
          'thursday': ['10:00-13:00'],
          'friday': ['10:00-13:00', '15:00-18:00'],
        },
        rating: 4.7,
        reviewsCount: 189,
        photoUrl: 'https://via.placeholder.com/200x200/2196F3/FFFFFF?text=Dr+Safarova',
        isAvailable: true,
        departments: [const Department(id: '2', name: 'Neurology')],
      ),
      Doctor(
        id: '3',
        institutionId: '2',
        name: 'Dr. Rustam Khamidov',
        specialization: 'Orthopedic Surgeon',
        experienceYears: 18,
        schedule: {
          'monday': ['08:00-11:00', '13:00-16:00'],
          'wednesday': ['08:00-11:00', '13:00-16:00'],
          'friday': ['08:00-11:00'],
        },
        rating: 4.8,
        reviewsCount: 312,
        photoUrl: 'https://via.placeholder.com/200x200/FF9800/FFFFFF?text=Dr+Khamidov',
        isAvailable: true,
        departments: [const Department(id: '3', name: 'Orthopedics')],
      ),
    ]);
  }

  void _generateMockPatients() {
    _patients.addAll([
      Patient(
        id: '1',
        fullName: 'Ahmad Mirzoev',
        phoneOrEmail: '+992 93 123 4567',
        preferredLanguage: PreferredLanguage.tajik,
      ),
      Patient(
        id: '2',
        fullName: 'Elena Petrova',
        phoneOrEmail: 'elena.petrova@email.com',
        preferredLanguage: PreferredLanguage.russian,
      ),
    ]);
  }
}
