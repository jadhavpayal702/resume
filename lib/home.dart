import 'package:flutter/material.dart';
import 'package:flutter_binding/resume.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String latitude = "Loading...";
  String longitude = "Loading...";
  @override
  void initState() {
    super.initState();
    getLocation();
  }

  Future<void> getLocation() async {
    LocationPermission permission;
    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    Position pos = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      latitude = pos.latitude.toString();
      longitude = pos.latitude.toString();
    });
  }

  Widget build(BuildContext context) {
    final provider = Provider.of<ResumeProvider>(context);
    return Scaffold(
      backgroundColor: provider.bgColor,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 127, 206, 233),
        title: Text(
          "Resume Generator",
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              getLocation();
            },
            child: Icon(Icons.location_on_outlined, size: 30),
          ),
          Padding(
            padding: EdgeInsets.only(top: 5),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Latitude:${latitude}",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                Text(
                  "Longitude:${longitude}",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ],
      ),
      body: provider.resume == null
          ? Center(child: CircularProgressIndicator())
          : Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.all(15),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Name:",
                            style: TextStyle(
                              fontSize: provider.fontSize,
                              color: provider.fontColor,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            "${provider.resume!.name}",
                            style: TextStyle(
                              fontSize: provider.fontSize,
                              color: provider.fontColor,
                              fontWeight: FontWeight.w300,
                            ),
                          ),

                          SizedBox(height: 10),
                          Text(
                            "Skills:",
                            style: TextStyle(
                              fontSize: provider.fontSize,
                              color: provider.fontColor,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            "${provider.resume!.skills}",
                            style: TextStyle(
                              fontSize: provider.fontSize,
                              color: provider.fontColor,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Projects:",
                            style: TextStyle(
                              fontSize: provider.fontSize,
                              color: provider.fontColor,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            "${provider.resume!.projects}",

                            style: TextStyle(
                              fontSize: provider.fontSize,
                              color: provider.fontColor,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(10),
                  child: Text(
                    "Adjust FontSize:",
                    style: TextStyle(
                      fontSize: provider.fontSize,
                      color: provider.fontColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Slider(
                  value: provider.fontSize,
                  min: 12,
                  max: 50,
                  onChanged: (value) => provider.setfontSize(value),
                ),
              ],
            ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(255, 127, 206, 233),
        onTap: (index) {
          if (index == 0) {
            pickColor(provider.setfontColor);
          } else {
            pickColor(provider.setbgColor);
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.color_lens),
            label: "FontColor",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.format_color_fill),
            label: "Background Color",
          ),
        ],
      ),
    );
  }

  void pickColor(Function(Color) onColorSelected) {
    showDialog(
      context: context,
      builder: (context) {
        Color tempColor = Colors.blue;

        return AlertDialog(
          content: SizedBox(
            height: 500,
            width: 500,
            child: ColorPicker(
              pickerColor: Colors.blue,
              onColorChanged: (color) => tempColor = color,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                onColorSelected(tempColor);
                Navigator.pop(context);
              },
              child: Text("Select"),
            ),
          ],
        );
      },
    );
  }
}
