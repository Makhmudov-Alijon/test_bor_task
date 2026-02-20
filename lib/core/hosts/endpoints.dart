import 'package:injectable/injectable.dart';

@injectable
class Endpoints {
  String get baseUrl => 'https://api.testbor.com';


  String get authGraphql => '$baseUrl/auth/graphql';

  String get profile => '$baseUrl/profile/graphql';
}
