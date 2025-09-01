import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:profile_module/src/model/profile_model.dart';

class ProfileService {
  Future<ProfileModel> fetchProfiles() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),
    );

    if (response.statusCode == 200) {
      // If the server did return a 200 OK response,
      // then parse the JSON.
      return ProfileModel.fromJson(jsonDecode(response.body));
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      throw Exception('Failed to load profile');
    }
  }
}
