import 'package:isar/isar.dart';

part 'user_session.g.dart';

@collection
class UserSession {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  String? username;
  
  bool isLoggedIn = false;
  
  DateTime? lastLogin;
}
