import 'dart:convert';

import 'package:final_project/model/properti.dart';
import 'package:http/http.dart' as http;

class PropertyController {
  static const String baseUrl = 'http://10.69.5.73:8080/api/properties';

  Future<List<Property>> fetchProperties() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      List<Property> properties =
          body.map((dynamic item) => Property.fromJson(item)).toList();
      return properties;
    } else {
      throw "Failed to load properties";
    }
  }

  Future<Property> fetchPropertyById(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/$id'));
    if (response.statusCode == 200) {
      return Property.fromJson(jsonDecode(response.body));
    } else {
      throw "Failed to load property";
    }
  }

  Future<Property> createProperty(Property property) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(property.toJson()),
    );
    if (response.statusCode == 201) {
      return Property.fromJson(jsonDecode(response.body));
    } else {
      throw "Failed to create property";
    }
  }

  Future<Property> updateProperty(int id, Property property) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(property.toJson()),
    );
    if (response.statusCode == 200) {
      return Property.fromJson(jsonDecode(response.body));
    } else {
      throw "Failed to update property";
    }
  }

  Future<void> deleteProperty(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    if (response.statusCode != 204) {
      throw "Failed to delete property";
    }
  }
}
