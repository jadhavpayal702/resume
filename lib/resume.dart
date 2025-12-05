import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_binding/db.dart';
import 'package:flutter_binding/modal.dart';
import 'package:http/http.dart' as http;

class ResumeProvider extends ChangeNotifier {
  ResumeModal? resume; //Store data from API

  double fontSize = 15;
  Color fontColor = Colors.black;
  Color bgColor = Colors.white;

  final db = ResumeDB();

  ResumeProvider() {
    fetchResume();
    loadResume();
  }

  Future<void> saveResume() async {
    await db.insertResume({
      "fontColor": fontColor.value,
      "bgColor": bgColor.value,
      "fontSize": fontSize,
    });
    notifyListeners();
  }

  Future<void> loadResume() async {
    final data = await db.getResume();

    if (data.isNotEmpty) {
      final row = data.last;

      fontColor = Color(row["fontColor"]);
      bgColor = Color(row["bgColor"]);
      fontSize = row["fontSize"];
      notifyListeners();
    }
  }

  Future<void> fetchResume() async {
    try {
      final url =
          "https://expressjs-api-resume-random.onrender.com/resume?name=payal";
      final uri = Uri.parse(url);
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        resume = ResumeModal.fromJson(jsonDecode(response.body));
        notifyListeners();
      } else {
        print("Failed to fetch resume. Status code: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching API $e");
    }
  }

  //fontSize change
  void setfontSize(double size) {
    fontSize = size;
    saveResume();
    notifyListeners();
  }

  //fontColor
  void setfontColor(Color color) {
    fontColor = color;
    saveResume();
    notifyListeners();
  }

  //bgColor
  void setbgColor(Color color) {
    bgColor = color;
    saveResume();
    notifyListeners();
  }
}
