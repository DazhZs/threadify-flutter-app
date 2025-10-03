class ServerException implements Exception {
  final String message;
  ServerException({
    this.message = 'Error en el servidor. Inténtalo de nuevo más tarde.',
  });
}

class NetworkException implements Exception {
  final String message;
  NetworkException({
    this.message =
        'No se pudo conectar a la red. Revisa tu conexión a internet.',
  });
}
