import 'package:flutter/material.dart';
import 'package:tugas_1_ppb/model/profile.dart';
import 'package:tugas_1_ppb/screen/detail_profile.dart';

class ListProfile extends StatefulWidget {
  const ListProfile({super.key});

  @override
  State<ListProfile> createState() => _ListProfileState();
}

class _ListProfileState extends State<ListProfile> {
  final List<Profile> profiles = [];

  int counter = 0;
  void addText() {
    setState(() {
      counter++;
      profiles.add(
        Profile(
          nama: "I Putu Bayu Gelgel Wiyantara $counter",
          nim: "123456789",
          bio: "Flutter Developer $counter",
          deskripsi033: "Seorang developer Flutter yang bersemangat dan kreatif.",
        )
      );
    });
  }

  void delete(int index) {
    setState(() {
      profiles.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("List Profile"),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView.builder(
        key: Key('list_profile'),
        itemCount: profiles.length,
        itemBuilder: (context, index) {
          final profile = profiles[index];
          return Dismissible(
            key: Key('profile_$index'),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(
                  profile.foto,
                ),
              ),
              title: Text(profile.nama),
              subtitle: Text(profile.bio),
              onTap: () {
                Navigator.push( 
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailProfile(
                      nama: profile.nama,
                      nim: profile.nim,
                      bio: profile.bio,
                      profile: profile,
                    ),
                  ),
                );
              },
            ),
            onDismissed: (direction) {
              delete(index);
            },
          );
        }
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          addText();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
