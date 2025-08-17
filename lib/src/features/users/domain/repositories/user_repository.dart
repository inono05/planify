
import '../entities/user_entity.dart';

abstract interface class IUserRepository {
  Future<List<UserEntity>> getUsers();
}
