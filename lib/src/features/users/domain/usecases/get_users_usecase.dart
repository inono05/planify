import '../entities/user_entity.dart';
import '../repositories/user_repository.dart';

class GetUsers {
  final IUserRepository _repository;

  GetUsers(this._repository);

  Future<List<UserEntity>> call() => _repository.getUsers();
}
