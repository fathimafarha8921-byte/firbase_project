import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

// class Userprofle extends StatelessWidget {
//   const Userprofle({super.key, required User User});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Column(
//           children: [
//             ListTile(
//               leading:
              
//                CircleAvatar(
//                 backgroundColor: Colors.amber,
//               ),
//               title: Text("Fathima farha"),
//             ),

//           ],
//         ),
//       ),
//     );
//   }
// }
class Userprofle extends StatelessWidget {
  final User user;

  const Userprofle({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User Profile")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(backgroundColor: Colors.amber,
            radius: 50,
            child: Text(user.displayName![0],style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),),
            SizedBox(height: 10,),
            Text("Welcome \n ${user.displayName}"),
            Text(user.email ?? ""),
          ],
        ),
      ),
    );
  }
}
