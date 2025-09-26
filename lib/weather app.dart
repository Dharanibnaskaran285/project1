import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
class checkweather extends StatefulWidget {
  const checkweather({super.key});
  @override
  State<checkweather> createState()=> _checkweatherState();
}
class _checkweatherState extends State<checkweather> {
  TextEditingController ctrl1=TextEditingController();
  // late final f1=  getDetails();

  var city="";
  Map<String,dynamic> bodyData={};
  getDetails() async{
    city=ctrl1.text;
    print("city name is $city");

    try {
      var apiResponse = await http.get(
          Uri.parse("https://api.openweathermap.org/data/2.5/weather?q=$city&appid=472abf555d54c5f397057947f07655e3"));


      if (apiResponse.statusCode == 200) {
        setState(() {
          bodyData=jsonDecode(apiResponse.body);
        });
        print(bodyData);
        return bodyData;
      }
      else {
        throw Exception("Failed to get data");
      }
    }
    catch(error){
      throw Exception(error);
    }
  }
  String getTemp(){
    try{
      var temp_kelvin= bodyData["main"]["temp"];
      var temp_celcius=temp_kelvin-273.15;
      return temp_celcius.toStringAsPrecision(4);
    }
    catch(_){
      return "null";
    }

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Center(child: Text(" Weather",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.blueAccent),)),
          // backgroundColor: Colors.transparent,
        ),
        // extendBodyBehindAppBar: true,

        body: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage("assets/img.png"),
                  fit: BoxFit.fill
              )
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                      controller: ctrl1,
                      decoration: InputDecoration(
                        labelText: "Enter City Name",
                        border: OutlineInputBorder(),
                      )
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(onPressed: (){
                  getDetails();
                  ctrl1.clear();
                }, child: Text("get weather",style:TextStyle(
                    fontWeight: FontWeight.bold,color: Colors.black),)),
              ),
              SizedBox(height: 10,),
              bodyData.isNotEmpty?
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(child: Text(bodyData["name"]??"No Data",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 40),)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Center(child: Text(getTemp(),style: TextStyle(
                          fontWeight: FontWeight.bold,fontSize: 50,color: Colors.black87),)),
                      Center(child: Text("°C",style: TextStyle(
                          fontWeight: FontWeight.bold,fontSize: 50,color: Colors.black87),)),
                    ],
                  ),
                ],
              ):Text("Please enter city")
            ],
          ),
        )

    );
  }
}
