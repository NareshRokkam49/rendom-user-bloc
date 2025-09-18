import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/user_model.dart';

class UserRepository {
  final String apiUrl = "https://randomuser.me/api/";

  Future<UserModel> fetchRandomUser() async {
    final response = await http.get(Uri.parse(apiUrl));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return UserModel.fromJson(data['results'][0]);
    } else {
      throw Exception('Failed to load user');
    }
  }
}
