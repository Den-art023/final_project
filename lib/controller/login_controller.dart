// login_controller.dart
import 'package:final_project/model/user.dart';
import 'package:http/http.dart' as http;

class LoginController {
  Future<Map<String, String>> loginUser(User user) async {
    final response = await http.post(
      Uri.parse('http://10.69.5.73:8080/api/users/login'),
      body: user.toJson(),
    );

    if (response.statusCode == 200) {
      return {'message': 'Login successful'};
    } else {
      return {'message': 'Invalid email or password'};
    }
  }
}
