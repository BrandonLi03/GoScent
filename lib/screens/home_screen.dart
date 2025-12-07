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
  String currentMode = "Auto";
  int selectedMinutes = 1; // default 1 menit

  @override
  void initState() {
    super.initState();
    mqtt.connect();
  }

  void modeChange() {
    if (currentMode == "Auto") {
      setState(() => currentMode = "Manual");
      mqtt.publish("GoScent/mode", "Manual");
    } else {
      setState(() => currentMode = "Auto");
      mqtt.publish("GoScent/mode", "Auto");
    }
  }

  void sprayNowPressed() {
    mqtt.publish("GoScent/spray", "Spray");
  }

  void sendMovement(String direction) {
    mqtt.publish("GoScent/direction", direction);
  }

  void stopMovement() {
    mqtt.publish("GoScent/direction", "Stop");
  }

  void sendTimerToMQTT(int minutes) {
    int seconds = minutes * 60;
    mqtt.publish("GoScent/timer", seconds.toString());
    print("Timer sent: $seconds seconds");
  }

  Widget movementButton(IconData icon, String direction) {
    return GestureDetector(
      onTapDown: (_) => sendMovement(direction),
      onTapUp: (_) => stopMovement(),
      onTapCancel: () => stopMovement(),
      child: Icon(
        icon,
        size: 60,
        color: AppColorStyles.colorScheme.primary,
      ),
    );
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
              const SizedBox(height: 100),
              Text('GoScent', style: AppTextStyles.Title1),
              Text('Roaming Air Refreshener Robot', style: AppTextStyles.Text1),
              const SizedBox(height: 20),
              SizedBox(
                width: 350,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Spray Timer", style: AppTextStyles.Title1),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColorStyles.colorScheme.tertiary,
                          width: 1.2,
                        ),
                      ),
                      child: DropdownButton<int>(
                        value: selectedMinutes,
                        underline: const SizedBox(),
                        items: const [
                          DropdownMenuItem(value: 1, child: Text("1 min")),
                          DropdownMenuItem(value: 2, child: Text("2 min")),
                          DropdownMenuItem(value: 5, child: Text("5 min")),
                          DropdownMenuItem(value: 10, child: Text("10 min")),
                          DropdownMenuItem(value: 20, child: Text("20 min")),
                          DropdownMenuItem(value: 30, child: Text("30 min")),
                        ],
                        onChanged: (value) {
                          setState(() {
                            selectedMinutes = value!;
                          });
                          sendTimerToMQTT(value!); // kirim ke MQTT
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: 350,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Mode', style: AppTextStyles.Title1),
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
                        currentMode,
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
                    movementButton(Icons.arrow_circle_up_sharp, "Forward"),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        movementButton(Icons.arrow_circle_left_sharp, "Left"),
                        movementButton(Icons.arrow_circle_right_sharp, "Right"),
                      ],
                    ),
                    // movementButton(Icons.arrow_circle_down_sharp, "Backward"),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: sprayNowPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColorStyles.colorScheme.primary,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 130, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text('Spray Now', style: AppTextStyles.TextButton2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
