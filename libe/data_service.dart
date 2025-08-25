import 'dart:convert';
import 'package:flutter/services.dart';

class Landmark {
  final String name;
  final String governorate;
  final String story;
  final String imagePath;
  final String type;

  Landmark({
    required this.name,
    required this.governorate,
    required this.story,
    required this.imagePath,
    required this.type
  });

  factory Landmark.fromJson(Map<String, dynamic> json) {
    return Landmark(
      name: json['name'],
      governorate: json['governorate'],
      story: json['story'],
      imagePath: json['imagePath'],
      type: json['type'],
    );
  }
}

Future<List<Landmark>> loadLandmarks() async {
  final String jsonString = await rootBundle.loadString('assets/data/landmarks.json');
  final List<dynamic> jsonList = json.decode(jsonString);
  return jsonList.map((json) => Landmark.fromJson(json)).toList();
}