import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          leading: IconButton(onPressed: () {}, icon: Icon(Icons.menu)),
          title: const Text(
            'Weather',
            style: TextStyle(color: Color.fromARGB(221, 255, 255, 255)),
          ),
          centerTitle: true,
          backgroundColor: Colors.teal,
          iconTheme: IconThemeData(color: Colors.white),
        ),
        body: _body(),
      ),
    );
  }
}

Widget _body() {
  return SingleChildScrollView(
    child: Column(
      children: <Widget>[
        _headerImage(),
        SafeArea(
          child: Padding(
            padding: EdgeInsets.all(14.0),
            child: Column(
              children: [
                _weatherDecription(),
                _temperature(),
                __temperatureForecast(),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _headerImage() {
  return Image(
    image: NetworkImage(
      "https://raw.githubusercontent.com/qknow/images/gh-pages/primary/primary-2-science/weather%20conditions/sunny-weather.jpg",
    ),
    fit: BoxFit.cover,
  );
}

Column _weatherDecription() {
  return Column(
    children: [
      Text(
        "Thursday - Semtember 18",
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
      Divider(),
      Text(
        "Lorem, ipsum dolor sit amet consectetur adipisicing elit. Soluta, dolores, optio incidunt, corrupti dicta id vel animi praesentium nam harum possimus aperiam velit accusamus. Voluptatem illo optio accusantium distinctio deleniti ut ea blanditiis commodi voluptates facere libero itaque quo dignissimos adipisci, molestias laboriosam. Pariatur impedit molestiae ab, minima nihil consequatur!",
        style: TextStyle(color: const Color.fromARGB(115, 16, 55, 3)),
      ),
      Divider(),
    ],
  );
}

Row _temperature() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: const <Widget>[
      Icon(Icons.wb_cloudy, color: Colors.blueGrey),
      SizedBox(width: 16.0),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const <Widget>[
          Text("12 Raining", style: TextStyle(color: Colors.deepPurple)),
          Text("Rivne Rivnenska obl", style: TextStyle(color: Colors.blueGrey)),
        ],
      ),
    ],
  );
}

Wrap __temperatureForecast() {
  return Wrap(
    spacing: 8.0,
    children: List.generate(8, (int index) {
      return Chip(
        label: Text('${index + 20}C', style: TextStyle(fontSize: 15.0)),
        avatar: Icon(Icons.wb_cloudy, color: Colors.blue.shade300),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18.0),
          side: BorderSide(color: Colors.grey),
        ),
        backgroundColor: Colors.grey.shade100,
      );
    }),
  );
  // return Wrap(
  //    children: <Widget>[
  //       Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         children: [_chip("Mon", 12), _chip("Tu", 14), _chip("We", 8)]),
  //     Row(
  //       mainAxisAlignment: MainAxisAlignment.spaceAround,
  //       children: [_chip("Th", 14), _chip("Fr", 15), _chip("Sut", 10)]),
  //   ],
  // );
}

Widget _chip(String day, int temperature) {
  return Chip(
    avatar: Icon(Icons.cloud, size: 24.0, color: Colors.blue),
    label: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(day, style: TextStyle(fontSize: 10.0)),
        Text("${temperature}C"),
      ],
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20.0),
      side: BorderSide(color: Colors.greenAccent, width: 3.0),
    ),
    backgroundColor: const Color.fromARGB(255, 212, 208, 208),
  );
}
