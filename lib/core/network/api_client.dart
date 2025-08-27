import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../data/models/institution.dart';
import '../data/models/doctor.dart';
import '../data/models/patient.dart';
import '../data/models/appointment_request.dart';

part 'api_client.g.dart';

@RestApi()
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  // Institutions
  @GET('/institutions')
  Future<List<Institution>> getInstitutions({
    @Query('page') int? page,
    @Query('limit') int? limit,
    @Query('type') String? type,
    @Query('ownership') String? ownership,
    @Query('region') String? region,
    @Query('rating') double? minRating,
    @Query('search') String? search,
  });

  @GET('/institutions/{id}')
  Future<Institution> getInstitution(@Path('id') String id);

  @GET('/institutions/top')
  Future<List<Institution>> getTopInstitutions();

  // Doctors
  @GET('/doctors')
  Future<List<Doctor>> getDoctors({
    @Query('page') int? page,
    @Query('limit') int? limit,
    @Query('institutionId') String? institutionId,
    @Query('specialization') String? specialization,
    @Query('rating') double? minRating,
    @Query('search') String? search,
  });

  @GET('/doctors/{id}')
  Future<Doctor> getDoctor(@Path('id') String id);

  @GET('/doctors/top')
  Future<List<Doctor>> getTopDoctors();

  // Appointments
  @POST('/appointments')
  Future<AppointmentRequest> createAppointment(@Body() AppointmentRequest request);

  @GET('/appointments')
  Future<List<AppointmentRequest>> getAppointments({
    @Query('patientId') String? patientId,
    @Query('doctorId') String? doctorId,
    @Query('status') String? status,
  });

  @GET('/appointments/{id}')
  Future<AppointmentRequest> getAppointment(@Path('id') String id);

  @PUT('/appointments/{id}')
  Future<AppointmentRequest> updateAppointment(
    @Path('id') String id,
    @Body() AppointmentRequest request,
  );

  // Patients
  @POST('/patients')
  Future<Patient> createPatient(@Body() Patient patient);

  @GET('/patients/{id}')
  Future<Patient> getPatient(@Path('id') String id);

  @PUT('/patients/{id}')
  Future<Patient> updatePatient(
    @Path('id') String id,
    @Body() Patient patient,
  );
}
