import 'package:flutter/material.dart';
import 'package:goscent_application/services/mqtt_services.dart';
import 'package:goscent_application/style/color.dart';
import 'package:goscent_application/style/font.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final mqtt = MQTTService();
  void initState() {
    super.initState();
    mqtt.connect();
  }

  void modeChange() {
    // publish mode Auto to Manual

  }

  void sprayNowPressed() {
    // publish spray now command
    mqtt.publish("test/topic", "data dari aplikasi");
  }

  void moveLeft() {
    // publish move left command
  }

  void moveRight() {
    // publish move right command
  }

  void moveUp() {
    // publish move up command
  }

  void moveDown() {
    // publish move down command
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorStyles.colorScheme.surface,
      body: SafeArea(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 100),
              Text(
                'GoScent',
                style: AppTextStyles.Title1,
              ),
              Text(
                'Roaming Air Refreshener Robot',
                style: AppTextStyles.Text1,
              ),
              const SizedBox(height: 20),
              Container(
                height: 65,
                width: 350,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColorStyles.colorScheme.tertiary,
                    width: 1.2,
                  ),
                ),
                alignment: Alignment.centerLeft,
                child: Text(
                  'Auto Spray Timer',
                  style: AppTextStyles.Text2,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: 350,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Mode',
                      style: AppTextStyles.Title1,
                    ),
                    ElevatedButton(
                      onPressed: modeChange,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        side: BorderSide(
                          color: AppColorStyles.colorScheme.tertiary,
                          width: 1.2,
                        ),
                        shadowColor: Colors.transparent,
                      ),
                      child: Text(
                        'Auto',
                        style: AppTextStyles.TextButton1,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Container(
                height: 270,
                width: 350,
                padding: const EdgeInsets.all(10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColorStyles.colorScheme.tertiary,
                    width: 1.2,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                        onPressed: moveUp,
                        icon: Icon(
                          Icons.arrow_circle_up_sharp,
                          size: 60,
                          color: AppColorStyles.colorScheme.primary,
                        )),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        IconButton(
                            onPressed: moveLeft,
                            icon: Icon(
                              Icons.arrow_circle_left_sharp,
                              size: 60,
                              color: AppColorStyles.colorScheme.primary,
                            )),
                        IconButton(
                            onPressed: moveRight,
                            icon: Icon(
                              Icons.arrow_circle_right_sharp,
                              size: 60,
                              color: AppColorStyles.colorScheme.primary,
                            )),
                      ],
                    ),
                    IconButton(
                        onPressed: moveDown,
                        icon: Icon(
                          Icons.arrow_circle_down_sharp,
                          size: 60,
                          color: AppColorStyles.colorScheme.primary,
                        )),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                  onPressed: sprayNowPressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColorStyles.colorScheme.primary,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 130, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'Spray Now',
                    style: AppTextStyles.TextButton2,
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
