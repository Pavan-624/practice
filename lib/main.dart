import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:math';
import "dart:async";
import 'package:http/http.dart' as http;



class Data {
  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;

  final String city;
  final String zipcode;

  final String lat;
  final String lng;

  final String companyName;
 
  Data({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.website,
   
    required this.city,
    required this.zipcode,
    required this.lat,
    required this.lng,
    required this.companyName,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    final address = json['address'] as Map<String, dynamic>;
    final geo = address['geo'] as Map<String, dynamic>;
    final company = json['company'] as Map<String, dynamic>;

    return Data(
      id: json['id'],
      name: json['name'],
      username: json['username'],
      email: json['email'],
      phone: json['phone'],
      website: json['website'],
    
      city: address['city'],
      zipcode: address['zipcode'],
      lat: geo['lat'],
      lng: geo['lng'],
      companyName: company['name'],
  
    );
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
     
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

 

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

Data? userData;
String? errorMessage;
bool isLoading = false;
late Future<List<Data>> usersFuture;

Future<List<Data>> dataJson() async{
  
try{
  final url = Uri.parse("https://jsonplaceholder.typicode.com/users");

  final response = await http.get(url);

  if(response.statusCode == 200){
    final List<dynamic> jsonData = jsonDecode(response.body);

   
      return jsonData
            .map((item) => Data.fromJson(item as Map<String, dynamic>))
            .toList();
    

  }

  
  else{
    throw Exception("Server error: ${response.statusCode}");
  }
}
catch(e){
  
    throw Exception("Failed to load data: $e");
   

  }




  // return null;


}
 



@override
void initState(){
  super.initState();
 usersFuture =  dataJson();
}
















































//   Timer? timer;
//   bool isRunning = false;



// void pause(){
//   timer?.cancel();
// }
//   void minus(){
//   setState(() {
//     if(isRunning == true){
//       timer?.cancel();
//     }

//     Future<void> goToOtherPage() async{
//   // setState(() {
//   //   isRunning = false;
//   // });

//   final bool? response = await Navigator.push(context, MaterialPageRoute(builder: (context) => OtherPage()));
//   if(response == true){
//     setState(() {
//       count = 10;
//       minus();
//     });
//   }
// }
    
//     timer = Timer.periodic(Duration(seconds: 1) , (_){
//      if(count == 0){
//       goToOtherPage();
//      }
//      else if( count > 0){
//       setState(() {
//         isRunning = true;
//         count--;
//       });
//      }
//     });
//   });
  
// }
// void startOrResume(){
// setState(() {
//   timer?.cancel();
// });

// setState(() {
//   isRunning = true;
// });



// Future<void> goToNewPage() async{
//   timer?.cancel();
//   setState(() {
//     isRunning = false;
//   });

//     final bool? response = await Navigator.push(context, MaterialPageRoute(builder: (context) => NewPage()));

//     if(response == true){
//       setState(() {
//         count = 10;
//         startOrResume();
//       });
//     }

// }


// timer = Timer.periodic(Duration(seconds: 1), (_){

//   if(count == 20){
//     goToNewPage();
//   }
//   else if(count > 0){
// setState(() {
//   count++;
// });
//   }
//   else{
//     timer?.cancel();
//     setState(() {
//        isRunning = false;

//     });
//   }
// }
// );


//  }

//    int count = 10;

//     void increase(){
//       setState(() {
//         count++;
//       });
//     }
//       void decrease(){
//         setState(() {
//           count--;
//         });
//       }

//    List<Color> items = [Colors.blue, Colors.white, Colors.lightGreen, Colors.lime, Colors.tealAccent];
//   Color rand = Colors.amber;
//   void changeColor(){
//     setState(() {
//            rand  = items[Random().nextInt(items.length)];

//     });

   
//     }
  

// bool isTapped = false;

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(

      body: 
      isLoading ? const Center(child: CircularProgressIndicator())
      :
      // ListView.builder(
      FutureBuilder(
        future: usersFuture,
         builder: (context, snapshot){
        if(snapshot.connectionState == ConnectionState.waiting){
            return Center(child: const CircularProgressIndicator());
        }
       if( snapshot.hasError){
          return Center(child: Text("${snapshot.error}"),);
        }

        if(snapshot.hasData){
          final userList = snapshot.data!;
      
        return ListView.builder(
          itemCount: userList.length,
          itemBuilder: (context, index){
          final user = userList[index];
        

         return ListTile(
          leading: CircleAvatar(child: Text("${user.id}"),),
          title: Text(user.name),
          subtitle: Text(user.email),
          trailing: const Icon(Icons.arrow_forward_ios),

          onTap: (){

            Navigator.push(context, MaterialPageRoute(builder: (context) => NewPage(data : user )));

          },
);
          }
        );

      }
      // )
return const Center(child: Text("No data available"),);
      },
      ),
      // appBar: AppBar(
      //   title: const Text("Practice Purpose"),
    );
  }
//       body: 
//          Center(
//            child: Container(
//             height: 700,
//             width: 400,
//             padding: EdgeInsets.all(15),
//             alignment: Alignment.center,
//             // decoration: ShapeDecoration(
              
//             //   image: DecorationImage(image: NetworkImage("https://hips.hearstapps.com/hmg-prod/images/gettyimages-1191062920.jpg?crop=1.00xw:0.834xh;0,0.0420xh"),fit: BoxFit.fill ),
//             //   shape: BoxBorder.all(
//             //     color: Colors.deepPurple,
//             //     width: 3,
//             //   )
//             // ),
//             decoration: BoxDecoration(
//               color: rand,
//               // image: DecorationImage(image: NetworkImage("https://hips.hearstapps.com/hmg-prod/images/gettyimages-1191062920.jpg?crop=1.00xw:0.834xh;0,0.0420xh"), fit: BoxFit.cover),
//               // boxShadow: [BoxShadow(
//               //   color: Colors.deepOrange,
//               //   blurStyle:BlurStyle.normal ,
//               //   blurRadius: 10,
//               //   offset: Offset(5, 5)
                

//               // ),],
//               border: Border.all(
//                 color: Colors.black,
//                 width: 2,
//               ),
//               borderRadius: BorderRadius.all(Radius.circular(15))
//             ),



//             child: Column(
//               children: [
                
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                 CircleAvatar(
                  
//                   backgroundImage: NetworkImage("https://media.istockphoto.com/id/2192499195/photo/studio-portrait-of-happy-multiracial-mid-adult-man-wearing-brown-shirt-toothy-smile.jpg?s=612x612&w=0&k=20&c=QO9XdwXJdi9xyqsKWnamn41hPTOMFEHx3P9v4zDvbOk="),
//                 ),
//                 SizedBox(width: 10,),

//                 Flexible(
//                   child: Text("Flutter Developer this is an example for ", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis,)),

//                 Spacer(),
//                 Icon(
//                   Icons.settings,
                  
//                 )


//                   ],
//                 ),

//                 SizedBox(height: 20,),

//                 Container(
//                   height: 300,

//                   decoration: BoxDecoration(
//                     image: DecorationImage(image: NetworkImage("https://thumbs.dreamstime.com/b/portrait-handsome-smiling-young-man-folded-arms-smiling-joyful-cheerful-men-crossed-hands-isolated-studio-shot-172869765.jpg"),alignment: Alignment.center,fit: BoxFit.fill)
//                   ),
//                 ),


//                 SizedBox(height: 10,),

//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [

//                     IconButton(onPressed: (){
//                       setState(() {
//                         isTapped = !isTapped;
//                       });
//                     }, icon:
//                     Icon(
//                     Icons.favorite, 
//                     color: isTapped? Colors.red : Colors.white),
//                     ),
                  
//                   SizedBox(width: 10,),

//                   Icon(
//                     Icons.comment_outlined
//                   ),

//                   SizedBox(width: 10,),
//                   Icon(
//                     CupertinoIcons.paperplane,

//                   ),
//                   Spacer(),

//                 IconButton(onPressed: (){
//                   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Image saved"),));
//                 }, icon:
//                 Icon(
//                   Icons.bookmark_border
//                 ))
//                   // Icon(
//                   //   Icons.bookmark_border
//                   // )
//                   ],
//                 ),

//                 SizedBox(height: 10,),
//               Column(
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
                      
//                     Text("Flutter Developer",textAlign: TextAlign.start, style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                     ),
                    
//                     ),
//                     SizedBox(width: 5,),
//                     Text("Life is good"),
//                   ],),
//                 ],
//               ),


//               SizedBox(height: 20,),

//               Text("Count : $count"),

//               Row(
//                 children: [
//                   ElevatedButton(onPressed: increase
//                   , child: Text("Increase")),

//                   SizedBox(width: 20,),
//                   ElevatedButton(onPressed: () async {
                    
//                   if(count > 1){
//                     decrease();
//                   }
//                   else{
//                     decrease();
//                    bool response = await Navigator.push(context, MaterialPageRoute(builder: (context) =>  NewPage()),);

//                    if(response){
//                     setState(() {
//                       count = 10;
//                     });
//                    }

//                   }
//                   }
//                   , child: Text("decrease")),


//                 ],
//               ),

              
//                 Row(
//                   children: [
//                      ElevatedButton(onPressed:(){
//                       startOrResume();
                    
//                      } 
//                   , child: Text("plus")),

//                   SizedBox(width: 20,),

//  ElevatedButton(onPressed:(){
//                       minus();
                    
//                      } 
//                   , child: Text("minus")),

//                   SizedBox(width: 20,),
//                   if(isRunning)...[
//                   ElevatedButton(onPressed:(){
//                       pause();
                    
//                      } 
//                   , child: Text("pause")),
//                   ],
//                   ],
//                 )



//                 // ElevatedButton(
//                 //   style: ElevatedButton.styleFrom(
//                 //     side: BorderSide(color: Colors.black),
//                 //   ),
                  
//                 //   onPressed: changeColor,
//                 //  child: Text("Click"),)
//               ],
//             ),
//                  ),
//          ),
//       );
//   }
//     }



// class NewPage extends StatelessWidget{

//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return Scaffold(
//       body: 
//       Center(
//         child: 
//         Container(
//           width: 350,
//           height: 400,
//           alignment: Alignment.center,
//           decoration: BoxDecoration(
//             border: Border.all(
//               color: Colors.blue,
//               width: 2,
//             )
//           ),
//           child: Column(
//             children: [
//               Text("Count reached 20", style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 25,
//               ),),

//               SizedBox(height: 20,),

//               Row(
//                 children: [
//                   ElevatedButton(onPressed: (){Navigator.pop(context,false);}, child: Text("Cancel")),

//                   SizedBox(width: 20,),

//                   ElevatedButton(onPressed:(){ Navigator.pop(context, true);}, child: Text("Reset")),
//                 ],
//               )
//             ],
//           ),
//         ),
//       ),
      
//     );
//   }

// }





// class OtherPage extends StatelessWidget{

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: 
//       Center(
//         child: 
//         Container(
//           width: 350,
//           height: 400,
//           alignment: Alignment.center,
//           decoration: BoxDecoration(
//             border: Border.all(
//               color: Colors.blue,
//               width: 2,
//             )
//           ),
//           child: Column(
//             children: [
//               Text("Count became to zero", style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 25,
//               ),),

//               SizedBox(height: 20,),

//               Row(
//                 children: [
//                   ElevatedButton(onPressed: (){Navigator.pop(context,false);}, child: Text("Cancel")),

//                   SizedBox(width: 20,),

//                   ElevatedButton(onPressed:(){ Navigator.pop(context, true);}, child: Text("Reset")),
//                 ],
//               )
//             ],
//           ),
//         ),
//       ),
      
//     );
//   }

// // }

// }

}



class NewPage extends StatelessWidget{

  final Data data;

  const NewPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: 
        Container(
          width: 350,
          height: 400,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(
              width: 2,
              color: Colors.black,
            )
          ),
          child: Column(
            children: [
              Text(data.city),
              SizedBox(height: 10,),
              Text(data.companyName),

            ],
          ),
        ),
      ),
    );
  }
}