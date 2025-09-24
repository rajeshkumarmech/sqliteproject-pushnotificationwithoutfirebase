// import 'package:flutter/material.dart';
// import 'package:sqflite/sqflite.dart';
// import 'package:sqlproject/model/itemmodel.dart';
// import 'package:sqlproject/sqlhelper/sqlhelper.dart';

// class Homescreen extends StatefulWidget {
//   const Homescreen({super.key});

//   @override
//   State<Homescreen> createState() => _HomescreenState();
// }

// class _HomescreenState extends State<Homescreen> {
//   final DatabaseHelper dbHelper = DatabaseHelper();

//   final TextEditingController _controller = TextEditingController();
//   List<Item> _items = [];
//     @override
//   void initState() {
//     super.initState();
//     _refreshItems();
//   }

//   Future<void> _refreshItems() async {
//     final data = await dbHelper.getItems();
//     setState(() {
//       _items = data.map((e) => Item.fromMap(e)).toList();
//     });
//   }

//   Future<void> _addItem(String title) async {
//     if (title.isEmpty) return;
//     await dbHelper.insertItem({'title': title});
//     _controller.clear();
//     _refreshItems();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: TextField(
//               controller: _controller,
//               decoration: InputDecoration(
//                 labelText: 'Item Title',
//                 suffixIcon: IconButton(
//                   icon: Icon(Icons.add),
//                   onPressed: () => _addItem(_controller.text),
//                 ),
//               ),
//             ),
//           ),
//           Expanded(
//             child: ListView.builder(
//               itemCount: _items.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(_items[index].title),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
