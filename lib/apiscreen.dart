import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../apicall/apicall.dart';
import '../model/postmodel.dart';
import '../sqlhelper/apihelper.dart';

class Apiscreen extends StatefulWidget {
  @override
  State<Apiscreen> createState() => _ApiscreenState();
}

class _ApiscreenState extends State<Apiscreen> {
  late Future<List<Post>> postsFuture;
  final Apihelper dbHelper = Apihelper.instance;

  @override
  void initState() {
    super.initState();
    postsFuture = loadPosts();
  }

  Future<List<Post>> loadPosts() async {
    var connectivityResult = await Connectivity().checkConnectivity();

    if (connectivityResult != ConnectivityResult.none) {
      try {
        // Fetch from API
        List<Post> posts = await fetchPostsFromApi();
        await dbHelper.insertPosts(posts); // store locally
        return posts;
      } catch (e) {
        print("API fetch failed: $e");
        return await dbHelper.getPosts(); // fallback
      }
    } else {
      // Offline
      return await dbHelper.getPosts();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('API Data Offline with SQLite')),
        body: FutureBuilder<List<Post>>(
          future: postsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(child: Text('No data available'));
            } else {
              List<Post> posts = snapshot.data!;
              return ListView.builder(
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(posts[index].title ?? ''),
                    subtitle: Text(posts[index].body?? ''),
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }
}
