import 'package:material_ui/material_ui.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        centerTitle: true,

        title: Text(
          "My First App",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w900,
          ),
        ),
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.menu, color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.chat, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.logout, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            height: 100,
            width: double.infinity,
            color: Colors.blue,
            child: Center(
              child: Text(
                "This is my first container",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
          Container(height: 100, color: Colors.pink),
          Container(height: 100, color: Colors.black),
          Container(height: 100, color: Colors.yellow),
          Container(height: 100, color: Colors.indigo),
          Row(
            children: [
              Container(height: 100, width: 50, color: Colors.blue),
              Container(height: 100, width: 50, color: Colors.yellow),
              Container(height: 100, width: 50, color: Colors.red),
              Container(height: 100, width: 50, color: Colors.green),
              Container(height: 100, width: 50, color: Colors.grey),
              Container(height: 100, width: 50, color: Colors.orange),
              Container(height: 100, width: 50, color: Colors.brown),
            ],
          ),
        ],
      ),
    );
  }
}
