import 'package:dio/dio.dart';
import 'package:dpwg_movil/app/data/dio.client.dart';
import 'package:dpwg_movil/app/data/preference.service.dart';
import 'package:dpwg_movil/models/index.dart';

class MainService {
  final Dio _dio = DioClient.instance;

  // ── Session ───────────────────────────────────────────────
  Future<bool> setSession(MedicalStaff user) =>
      PreferenceService.setSession(user);

  Future<MedicalStaff> getSession() =>
      PreferenceService.getSession();

  // ── Login ─────────────────────────────────────────────────
  Future<dynamic> login(String username, String password) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: {'username': username, 'password': password},
        // Forzar que el login no lleve el token antiguo
        options: Options(extra: {'skipAuth': true}), 
      );

      print("respoinse.status");
      print(response);

      if (response != null) {
        final user = MedicalStaff.fromJson(response.data);
        await PreferenceService.setSession(user);
        // Sincronizar el token en memoria del interceptor
        print("<<<<<<<<<<<<<<user.token!>>>>>>>>>>>>>>");
        print(user.token!);
        await DioClient.updateToken(user.token!); 
      }
      return response.data;
    } on DioException catch (e) {
      // Devolver mensaje de error más claro
      return {'message': _mapDioError(e), 'error': true};
    }
  }

  Future<dynamic> searchPatient(dynamic body) async {
    try {
      final response = await _dio.post(
        '/patient/where',
        data: body,
        // Forzar que el login no lleve el token antiguo
      );

      return response.data;
    } on DioException catch (e) {
      // Devolver mensaje de error más claro
      return {'message': _mapDioError(e), 'error': true};
    }
  }

  Future<dynamic> searchMedicalHistory(dynamic body) async {
    try {
      final response = await _dio.post(
        '/medical-history/where',
        data: body,
        // Forzar que el login no lleve el token antiguo
      );

      return response.data;
    } on DioException catch (e) {
      // Devolver mensaje de error más claro
      return {'message': _mapDioError(e), 'error': true};
    }
  }

  Future<dynamic> updateMedicalHistory(String id, dynamic body) async {
    try {
      final response = await _dio.put(
        '/medical-history/$id',
        data: body,
        // Forzar que el login no lleve el token antiguo
      );

      return response.data;
    } on DioException catch (e) {
      // Devolver mensaje de error más claro
      return {'message': _mapDioError(e), 'error': true};
    }
  }

  Future<dynamic> allVaccines(dynamic body) async {
    try {
      final response = await _dio.post(
        '/vaccine/where',
        data: body,
        // Forzar que el login no lleve el token antiguo
      );

      return response.data;
    } on DioException catch (e) {
      // Devolver mensaje de error más claro
      return {'message': _mapDioError(e), 'error': true};
    }
  }

  Future<dynamic> allDoses(dynamic body) async {
    try {
      final response = await _dio.post(
        '/dose/where',
        data: body,
        // Forzar que el login no lleve el token antiguo
      );

      return response.data;
    } on DioException catch (e) {
      // Devolver mensaje de error más claro
      return {'message': _mapDioError(e), 'error': true};
    }
  }

  // ── Ejemplo: Obtener perfil ────────────────────────────────
  Future<dynamic> getProfile() async {
    try {
      final response = await _dio.get('/profile/where');
      return response.data;
    } on DioException catch (e) {
      return {'message': _mapDioError(e), 'error': true};
    }
  }

  // Mapeo unificado de errores
  String _mapDioError(DioException e) {
    if (e.response?.statusCode == 401) return 'La sesión ha expirado, por favor inicia sesión nuevamente';
    if (e.type == DioExceptionType.connectionTimeout) return 'Tiempo de conexión agotado';
    if (e.type == DioExceptionType.connectionError) return 'Error de red, por favor verifica tu conexión';
    return e.message ?? 'Error desconocido';
  }
}