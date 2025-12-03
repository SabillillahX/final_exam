enum DataSource {
  /// Request berhasil (HTTP 200-299)
  success,
  
  /// Request tidak valid atau data yang dikirim salah (HTTP 400)
  badRequest,
  
  /// Tidak memiliki autoritas untuk mengakses resource (HTTP 401)
  unauthorised,
  
  /// Akses ditolak, tidak memiliki permission (HTTP 403)
  forbidden,
  
  /// Resource tidak ditemukan (HTTP 404)
  notFound,
  
  /// Method tidak diizinkan (HTTP 405)
  methodNotAllowed,
  
  /// Konflik dengan state saat ini (HTTP 409)
  conflict,
  
  /// Entitas terlalu besar (HTTP 413)
  requestEntityTooLarge,
  
  /// Rate limit exceeded (HTTP 429)
  tooManyRequests,
  
  /// Error server internal (HTTP 500)
  internalServerError,
  
  /// Service tidak tersedia (HTTP 503)
  serviceUnavailable,
  
  // Client-side errors
  /// Timeout saat connect ke server
  connectTimeout,
  
  /// Timeout saat mengirim data
  sendTimeout,
  
  /// Timeout saat menerima response
  receiveTimeout,
  
  /// Tidak ada koneksi internet
  noInternetConnection,
  
  /// Request dibatalkan oleh user
  cancelled,
  
  /// Error tidak diketahui
  unknown,
  
  /// Error default untuk fallback
  defaultError,
}

class Failure {
  final int code;
  final String message;

  const Failure({
    required this.code,
    required this.message,
  });

  @override
  String toString() => 'Failure(code: $code, message: $message)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Failure && other.code == code && other.message == message;
  }

  @override
  int get hashCode => code.hashCode ^ message.hashCode;
}

/// Constants untuk Response Codes
class ResponseCode {
  static const int success = 200;
  
  // Client errors (4xx)
  static const int badRequest = 400;
  static const int unauthorised = 401;
  static const int forbidden = 403;
  static const int notFound = 404;
  static const int methodNotAllowed = 405;
  static const int conflict = 409;
  static const int requestEntityTooLarge = 413;
  static const int tooManyRequests = 429;
  
  // Server errors (5xx)
  static const int internalServerError = 500;
  static const int serviceUnavailable = 503;
  
  // Client-side errors (custom codes)
  static const int connectTimeout = -1;
  static const int sendTimeout = -2;
  static const int receiveTimeout = -3;
  static const int noInternetConnection = -4;
  static const int cancelled = -5;
  static const int unknown = -6;
  static const int defaultError = -7;
}

class ResponseMessage {
  // Success
  static const String success = "Operasi berhasil";
  
  // Client errors (4xx)
  static const String badRequest = "Data yang dikirim tidak valid. Periksa kembali input Anda";
  static const String unauthorised = "Sesi Anda telah berakhir. Silakan login kembali";
  static const String forbidden = "Anda tidak memiliki akses untuk melakukan aksi ini";
  static const String notFound = "Data yang Anda cari tidak ditemukan";
  static const String methodNotAllowed = "Metode request tidak diizinkan";
  static const String conflict = "Terjadi konflik dengan data yang sudah ada";
  static const String requestEntityTooLarge = "Ukuran file terlalu besar";
  static const String tooManyRequests = "Terlalu banyak request. Silakan coba lagi nanti";
  
  // Server errors (5xx)
  static const String internalServerError = "Terjadi kesalahan pada server. Silakan coba lagi";
  static const String serviceUnavailable = "Layanan sedang tidak tersedia. Silakan coba lagi nanti";
  
  // Client-side errors
  static const String connectTimeout = "Koneksi timeout. Periksa koneksi internet Anda";
  static const String sendTimeout = "Timeout saat mengirim data. Silakan coba lagi";
  static const String receiveTimeout = "Timeout saat menerima response. Silakan coba lagi";
  static const String noInternetConnection = "Tidak ada koneksi internet. Periksa koneksi Anda";
  static const String cancelled = "Request dibatalkan";
  static const String unknown = "Terjadi kesalahan yang tidak diketahui";
  static const String defaultError = "Terjadi kesalahan. Silakan coba lagi";

  // Network specific messages
  static const String connectionError = "Tidak dapat terhubung ke server. Periksa koneksi internet Anda";
  static const String socketException = "Koneksi ke server terputus. Periksa koneksi internet Anda";
  static const String formatException = "Format data tidak valid";
  static const String certificateException = "Sertifikat keamanan tidak valid";
  
  // Custom business logic messages
  static const String storageFullError = "Penyimpanan di akun Anda penuh. Silakan upgrade layanan Anda";
  static const String invalidOtp = "Kode OTP tidak sesuai";
  static const String sessionExpired = "Sesi tidak valid atau token hilang. Silakan login ulang";
  static const String permissionDenied = "Anda tidak memiliki izin untuk melakukan aksi ini";
  static const String fileNotFound = "File yang Anda cari tidak ditemukan";
  static const String fileTooLarge = "Ukuran file melebihi batas maksimum";
  static const String unsupportedFormat = "Format file tidak didukung";
  
  // Generic messages
  static const String tryAgainLater = "Silakan coba lagi dalam beberapa saat";
  static const String contactSupport = "Jika masalah berlanjut, hubungi tim dukungan";
  static const String checkInternet = "Periksa koneksi internet Anda dan coba lagi";
}

extension DataSourceExtension on DataSource {
  Failure getFailure() {
    switch (this) {
      case DataSource.success:
        return const Failure(
          code: ResponseCode.success,
          message: ResponseMessage.success,
        );
        
      case DataSource.badRequest:
        return const Failure(
          code: ResponseCode.badRequest,
          message: ResponseMessage.badRequest,
        );
        
      case DataSource.unauthorised:
        return const Failure(
          code: ResponseCode.unauthorised,
          message: ResponseMessage.unauthorised,
        );
        
      case DataSource.forbidden:
        return const Failure(
          code: ResponseCode.forbidden,
          message: ResponseMessage.forbidden,
        );
        
      case DataSource.notFound:
        return const Failure(
          code: ResponseCode.notFound,
          message: ResponseMessage.notFound,
        );
        
      case DataSource.methodNotAllowed:
        return const Failure(
          code: ResponseCode.methodNotAllowed,
          message: ResponseMessage.methodNotAllowed,
        );
        
      case DataSource.conflict:
        return const Failure(
          code: ResponseCode.conflict,
          message: ResponseMessage.conflict,
        );
        
      case DataSource.requestEntityTooLarge:
        return const Failure(
          code: ResponseCode.requestEntityTooLarge,
          message: ResponseMessage.requestEntityTooLarge,
        );
        
      case DataSource.tooManyRequests:
        return const Failure(
          code: ResponseCode.tooManyRequests,
          message: ResponseMessage.tooManyRequests,
        );
        
      case DataSource.internalServerError:
        return const Failure(
          code: ResponseCode.internalServerError,
          message: ResponseMessage.internalServerError,
        );
        
      case DataSource.serviceUnavailable:
        return const Failure(
          code: ResponseCode.serviceUnavailable,
          message: ResponseMessage.serviceUnavailable,
        );
        
      case DataSource.connectTimeout:
        return const Failure(
          code: ResponseCode.connectTimeout,
          message: ResponseMessage.connectTimeout,
        );
        
      case DataSource.sendTimeout:
        return const Failure(
          code: ResponseCode.sendTimeout,
          message: ResponseMessage.sendTimeout,
        );
        
      case DataSource.receiveTimeout:
        return const Failure(
          code: ResponseCode.receiveTimeout,
          message: ResponseMessage.receiveTimeout,
        );
        
      case DataSource.noInternetConnection:
        return const Failure(
          code: ResponseCode.noInternetConnection,
          message: ResponseMessage.noInternetConnection,
        );
        
      case DataSource.cancelled:
        return const Failure(
          code: ResponseCode.cancelled,
          message: ResponseMessage.cancelled,
        );
        
      case DataSource.unknown:
        return const Failure(
          code: ResponseCode.unknown,
          message: ResponseMessage.unknown,
        );
        
      case DataSource.defaultError:
        return const Failure(
          code: ResponseCode.defaultError,
          message: ResponseMessage.defaultError,
        );
    }
  }
}
