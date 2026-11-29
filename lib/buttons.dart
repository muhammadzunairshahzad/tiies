import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:material_ui/material_ui.dart';

class Buttons extends StatefulWidget {
  const Buttons({super.key});

  @override
  State<Buttons> createState() => _ButtonsState();
}

class _ButtonsState extends State<Buttons> {
  @override
  Widget build(BuildContext context) {
    double height = 200;
    changeSize() {
      height = 100;
    }

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("Clicked on Floating Action Button");
        },
        child: Icon(Icons.add),
      ),
      body: SafeArea(
        top: true,
        bottom: false,
        child: Stack(
          children: [
            Image.asset("assets/bmw.jpg"),
            Container(color: Colors.white.withOpacity(0.5)),
            SingleChildScrollView(
              child: Column(
                children: [
                  TextField(),
                  TextFormField(),
                  SpinKitRotatingCircle(color: Colors.red, size: 150.0),
                  SpinKitFadingCircle(
                    itemBuilder: (BuildContext context, int index) {
                      return DecoratedBox(
                        decoration: BoxDecoration(
                          color: index.isEven ? Colors.red : Colors.green,
                        ),
                      );
                    },
                  ),
                  SpinKitPianoWave(
                    itemBuilder: (BuildContext context, int index) {
                      return DecoratedBox(
                        decoration: BoxDecoration(
                          color: index.isEven ? Colors.red : Colors.green,
                        ),
                      );
                    },
                  ),
                  TextButton(
                    onPressed: () {
                      print("Click");
                    },
                    child: Text(
                      "Click Me",
                      style: TextStyle(color: Colors.red, fontSize: 20),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      print("Clicked on Icon Button");
                    },
                    icon: Icon(Icons.add, size: 20, color: Colors.blue),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      print("Clicked on Elevated Button");
                    },
                    child: Text("Elevated Button"),
                  ),
                  OutlinedButton(
                    onPressed: () {
                      print("Clicked on Outlined Button");
                    },
                    child: Text("Outlined Button"),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      print("Clicked on Text Button");
                    },
                    icon: Icon(Icons.add),
                    label: Text("Text Button"),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {
                      print("Clicked on Outlined Button");
                    },
                    icon: Icon(Icons.add),
                    label: Text("Outlined Button"),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      print("Clicked on Elevated Button");
                    },
                    icon: Icon(Icons.add),
                    label: Text("Elevated Button"),
                  ),
                  GestureDetector(
                    onTap: () {
                      print("Login");
                    },

                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      height: 60,
                      width: 150,
                      child: Center(
                        child: Text(
                          "Login",
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  InkWell(
                    onTap: () {
                      print("Login");
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      height: 60,
                      width: 150,
                      child: Center(
                        child: Text(
                          "Login",
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      changeSize();
                    },
                    child: Image.asset("assets/bmw.jpg", height: 200),
                  ),

                  Image.network(
                    "https://www.google.com/images/branding/googlelogo/2x/googlelogo_color_272x92dp.png",
                    height: 100,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
