class RemoteException implements Exception {
  final String message;

  const RemoteException({
    required this.message,
  });
}
