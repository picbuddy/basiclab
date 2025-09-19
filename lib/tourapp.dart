import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'tour.dart';

void main() {
  runApp(MyTourApp());
}

class MyTourApp extends StatelessWidget {
  const MyTourApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'OpenAPI Demo', home: MyTourAppHome());
  }
}

class MyTourAppHome extends StatefulWidget {
  const MyTourAppHome({super.key});

  @override
  State<MyTourAppHome> createState() => _MyTourAppHomeState();
}

class _MyTourAppHomeState extends State<MyTourAppHome> {
  List<TourData> tourData = List.empty(growable: true);

  void getAreaList({
    required int area,
    required int page,
    required int contentTypeId,
  }) async {
    var url =
        'https://apis.data.go.kr/B551011/KorService2/areaBasedSyncList2?numOfRows=10&pageNo=1&MobileOS=AND&MobileApp=myApp&serviceKey=xEZPmx1DChj5njfuARu%2FvuZu2M%2FoWV1i6S7%2B1n8uFXzb8G4%2FHddhmPwTDXfNBdIn%2FUb6duu2t2VBTISpBQlM%2BA%3D%3D&_type=json&arrange=A&contentTypeId=12&areaCode=1&sigunguCode=1';
    var response = await http.get(Uri.parse(url));
    String body = utf8.decode(response.bodyBytes);
    var json = jsonDecode(body);
    List jsonArray = json['response']['body']['items']['item'];
    tourData.clear();
    for (var s in jsonArray) {
      setState(() {
        tourData.add(TourData.fromJason(s));
      });
    }
  }

  ImageProvider<Object> getImage(String? imagePath) {
    if (imagePath != null && imagePath.length > 10) {
      return NetworkImage(imagePath);
    } else {
      return AssetImage('images/nomap.jpg');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tour API')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            ElevatedButton(
              onPressed: () {
                getAreaList(area: 1, page: 1, contentTypeId: 12);
              },
              child: Text('Get tourdata from API'),
            ),
            Expanded(
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return Card(
                    child: InkWell(
                      child: Row(
                        children: <Widget>[
                          Container(
                            margin: EdgeInsets.all(5),
                            width: 100.0,
                            height: 80.0,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              image: DecorationImage(
                                image: getImage(tourData[index].imagePath),
                              ),
                            ),
                          ),
                          SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: <Widget>[
                                Text(
                                  tourData[index].title!,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  tourData[index].address!,
                                  style: TextStyle(fontSize: 15),
                                  maxLines: 1, // 2줄까지 허용하려면 2로
                                  overflow: TextOverflow.ellipsis, // 넘치면 ...
                                  softWrap: false, // 줄바꿈 원하면 true
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                itemCount: tourData.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
