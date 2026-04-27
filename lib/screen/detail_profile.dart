import 'package:flutter/material.dart';
import 'package:tugas_1_ppb/model/profile.dart';
import 'package:tugas_1_ppb/screen/edit_profile.dart';

class DetailProfile extends StatefulWidget {
  final String nama;
  final String nim;
  final String bio;
  final Profile? profile;

  const DetailProfile({
    super.key,
    required this.nama,
    required this.nim,
    required this.bio,
    this.profile,
  });

  @override
  State<DetailProfile> createState() => _DetailProfileState();
}

class _DetailProfileState extends State<DetailProfile> {
  late String _nama;
  late String _nim;
  late String _bio;

  late Profile _profile;

  @override
  void initState() {
    super.initState();
    _nama = widget.nama;
    _nim = widget.nim;
    _bio = widget.bio;
    _profile = widget.profile ?? Profile(nama: _nama, nim: _nim, bio: _bio);
  }

  @override
  Widget build(BuildContext context) {
    const String appTitle = "Detail Profile";
    return Scaffold(
      appBar: AppBar(title: Text(appTitle), backgroundColor: Colors.white12),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 300,
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/bananabg.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    right: 5,
                    child: Container(
                      margin: EdgeInsets.all(10),
                      child: ElevatedButton(
                        onPressed: () async {
                          final Profile? updatedProfile = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EditProfile(
                                profile: Profile(
                                  nama: _nama,
                                  nim: _nim,
                                  bio: _bio,
                                  foto: _profile.foto,
                                ),
                              ),
                            ),
                          );

                          if (updatedProfile != null) {
                            setState(() {
                              _nama = updatedProfile.nama;
                              _bio = updatedProfile.bio;
                            });
                          }
                        },
                        child: Icon(
                          Icons.edit,
                          color: const Color.fromARGB(255, 219, 102, 102),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 90,
                    child: Container(
                      margin: EdgeInsets.all(16),
                      child: CircleAvatar(
                        radius: 80,
                        backgroundImage: NetworkImage(
                          'https://avatars.githubusercontent.com/u/2415354033?v=4',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Text(
              _nama,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(_nim, style: TextStyle(fontSize: 18, color: Colors.grey)),
            Text(
              _bio,
              style: TextStyle(fontSize: 16, color: Colors.deepPurple),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                '$_nama adalah seorang mahasiswa yang sedang menempuh pendidikan di Universitas Udayana. Dia memiliki minat yang besar dalam bidang teknologi dan pemrograman, serta aktif dalam berbagai kegiatan kampus. Selain itu, dia juga dikenal sebagai pribadi yang ramah dan mudah bergaul dengan teman-temannya.',
                style: TextStyle(fontSize: 16, height: 1.5),
                textAlign: TextAlign.justify,
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
