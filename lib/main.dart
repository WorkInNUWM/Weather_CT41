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
                Column(
                  children: [
                    Text(
                      "Thursday - Semtember 18",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Divider(),
                    Text(
                      "Lorem, ipsum dolor sit amet consectetur adipisicing elit. Soluta, dolores, optio incidunt, corrupti dicta id vel animi praesentium nam harum possimus aperiam velit accusamus. Voluptatem illo optio accusantium distinctio deleniti ut ea blanditiis commodi voluptates facere libero itaque quo dignissimos adipisci, molestias laboriosam. Pariatur impedit molestiae ab, minima nihil consequatur!",
                      style: TextStyle(
                        color: const Color.fromARGB(115, 16, 55, 3),
                      ),
                    ),
                  ],
                ),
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
