class Profile {
  final String nama;
  final String nim;
  final String bio;
  final String foto;
  final String deskripsi033;

  Profile({
    required this.nama,
    required this.nim,
    required this.bio,
    this.foto = 'https://picsum.photos/200',
    this.deskripsi033 = "",
  });
}
