import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:world_news/core/thems/colors.dart';

class Http extends StatefulWidget {
  Http({Key? key}) : super(key: key);

  @override
  _HttpState createState() => _HttpState();
}

class _HttpState extends State<Http> {
  List data = [];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: 'TimesNewRoman',
        scaffoldBackgroundColor: AppColor.SocondColor,
      ),

      home: Scaffold(
        appBar: AppBar(title: Text("H.W Http"), backgroundColor: Colors.blue),
        body: ListView(
          children: [
            Container(
              margin: EdgeInsets.all(10),
              child: MaterialButton(
                color: Colors.grey[300],
                onPressed: () async {
                  Response response = await get(
                    Uri.parse("https://jsonplaceholder.typicode.com/comments"),
                  );
                  setState(() {});
                  data = jsonDecode(response.body);
                  // print(data);
                },
                child: Text("Http"),
              ),
            ),
            ...List.generate(
              data.length,
              (index) => Container(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 235, 190, 190),
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  border: Border.all(color: Colors.black),
                ),

                margin: EdgeInsets.all(10),
                padding: EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data[index]['name'],
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(data[index]['email'], style: TextStyle(fontSize: 16)),
                    Text(
                      data[index]['body'],
                      style: TextStyle(
                        fontSize: 14,
                    
                      ),
                    ),
                  ],
                ),
                // Card(
                //   child: ListTile(
                //     title: Text(data[index]['name']),
                //     subtitle: Text(data[index]['email']),
                //   ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
