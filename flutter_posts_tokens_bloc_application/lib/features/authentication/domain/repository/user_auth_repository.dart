abstract class UserAuthRepository {

  Future<String> signup(
    {
    required String email,
    required String password,
    required String name,
    required String username,
    required String role,
    }
  );
  Future<Map<String, dynamic>> login({required String username, required String password});

  Future<bool> isTokenValid();
}