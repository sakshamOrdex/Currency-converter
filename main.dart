import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Home(), debugShowCheckedModeBanner: false);
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _Home();
}

class _Home extends State<Home> {
  TextEditingController inrControl = TextEditingController();
  String result = "";

  void dollar() {
    double rs = double.parse(inrControl.text);
    double convert = rs * 0.011;

    setState(() {
      result =
          "${rs.toStringAsFixed(2)} INR = ${convert.toStringAsFixed(4)} Dollars";
      inrControl.clear();
    });
  }

  void euro() {
    double rs = double.parse(inrControl.text);
    double convert = rs * 0.0099;

    setState(() {
      result =
          "${rs.toStringAsFixed(2)} INR = ${convert.toStringAsFixed(4)} Euros";
      inrControl.clear();
    });
  }

  void pound() {
    double rs = double.parse(inrControl.text);
    double convert = rs * 0.0085;

    setState(() {
      result =
          "${rs.toStringAsFixed(2)} INR = ${convert.toStringAsFixed(4)} Pounds";
      inrControl.clear();
    });
  }

  void aed() {
    double rs = double.parse(inrControl.text);
    double convert = rs * 0.042;

    setState(() {
      result =
          "${rs.toStringAsFixed(2)} INR = ${convert.toStringAsFixed(4)} Dirhams";
      inrControl.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(0, 64, 108, 1),
      appBar: AppBar(
        title: Text(
          "Converter",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color.fromRGBO(0, 51, 86, 1),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            height: 500,
            child: Column(
              children: [
                Text(
                  "Convert",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 50),
                SizedBox(
                  width: 200.0,
                  child: TextField(
                    controller: inrControl,
                    keyboardType: TextInputType.number,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                    decoration: InputDecoration(
                      hintText: "Enter amount in INR",
                      hintStyle: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w300,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 1.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 1.2),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 50),

                LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth > 600) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton(
                            onPressed: dollar,
                            child: Text("Dollar"),
                          ),
                          ElevatedButton(
                            onPressed: pound,
                            child: Text("Pound"),
                          ),
                          ElevatedButton(onPressed: euro, child: Text("Euro")),
                          ElevatedButton(onPressed: aed, child: Text("Dirham")),
                        ],
                      );
                    } else {
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton(
                            onPressed: dollar,
                            child: Text("Dollar"),
                          ),
                          SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: pound,
                            child: Text("Pound"),
                          ),
                          SizedBox(height: 10),
                          ElevatedButton(onPressed: euro, child: Text("Euro")),
                          SizedBox(height: 10),
                          ElevatedButton(onPressed: aed, child: Text("Dirham")),
                        ],
                      );
                    }
                  },
                ),
                SizedBox(height: 50),
                Text(
                  result,
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
