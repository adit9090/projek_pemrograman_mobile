class Mahasiswa {
  final String nim;
  final String nama;
  final double ipk;

  // Named parameters ditandai dengan kurung kurawal.
  Mahasiswa({
    required this.nim,
    required this.nama,
    required this.ipk,
  });

  void tampilInfo() {
    print('NIM  : $nim');
    print('Nama : $nama');
    print('IPK  : ${ipk.toStringAsFixed(2)}');
    print('----------------------');
  }
}
