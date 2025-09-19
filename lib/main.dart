import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: imageSizer(),
    );
  }
}
class imageSizer extends StatefulWidget {
  const imageSizer({super.key});

  @override
  State<imageSizer> createState() => _imageSizerState();
}

class _imageSizerState extends State<imageSizer> {
  double size = 150.0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:  Colors.purple,
        centerTitle: true,
        title: Center(
          child: Text("ImageSizer",style: TextStyle(color: Colors.purple),),
         
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 200,
            width: 300,
            child: Stack(
              alignment: Alignment.center,
            children: [
             
              
              

              Transform.rotate(angle: 15,child: Image.network("https://images.pexels.com/photos/1346086/pexels-photo-1346086.jpeg"),),

              Transform.rotate(angle: 10,child: Image.network("https://images.pexels.com/photos/2523934/pexels-photo-2523934.jpeg"),),
              
              Transform.rotate(angle: 20,child: Image.network("https://images.pexels.com/photos/1805164/pexels-photo-1805164.jpeg"),),

               Transform.rotate(angle: 5,
              child: Image.network("https://images.pexels.com/photos/1458916/pexels-photo-1458916.jpeg"),),
          
            ],

          ),
          ),
          Center(
            child: Container(
          height: size,
          width: size,
          child: Image.network("https://images.pexels.com/photos/59523/pexels-photo-59523.jpeg"),
         ),
          ),
          const SizedBox(width: 20,), 
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed:(){
                setState(() {
                size += 10;
                
              });
              }, child: Text("Size Increase")),
              const SizedBox(width: 20,),
              ElevatedButton(
                onPressed:(){
                setState(() {
                size -= 50;
                
              });
              }, child: Text("Size Increase"))
            ],
          ),
          
         
        ],
      ),
    );
  }
}