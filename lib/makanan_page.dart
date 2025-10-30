import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MakananPage extends StatelessWidget {
  const MakananPage({super.key});

  final List<Map<String, dynamic>> makanan = const [
    {
      'nama': 'Roti Tan Keng Cu',
      'gambar': '',
      'resep': '''
      Bahan-bahan:
Tepung terigu protein tinggi: 500 gr
Gula pasir: 150 gr
Ragi instan: 11 gr (1 sachet)
Telur: 2 butir
Susu cair hangat: 200 ml
Mentega: 50 gr
Garam: 1/2 sdt
Vanili: 1 sdt.
      ''',
    },
    {
      'nama': 'Geco Cianjur',
      'gambar': '',
      'resep': '''
      Bahan-bahan:
Tauge segar: 300 gr
Tahu putih: 5 potong (digoreng setengah matang)
Ketupat: 2–3 buah, potong kotak kecil
Tauco Cianjur: 3–4 sdm
Air: 250 ml
Bawang merah: 3 siung, iris tipis
Bawang putih: 2 siung, cincang halus
Cabe merah keriting: 5 buah (sesuai selera)
Gula merah: 1 sdt
Garam: 1/2 sdt
Minyak untuk menumis: 2 sdm.
      ''',
    },
    {
      'nama': 'Peuyeum Cianjur',
      'gambar': '',
      'resep': '''
      Bahan-bahan:

Singkong putih: 1 kg (pilih yang segar dan tidak terlalu tua)
Ragi tape (ragi khusus fermentasi): ± 2–3 sdt
Daun pisang (untuk membungkus, optional).
      ''',
    },
    {
      'nama': 'Manisan Cianjur',
      'gambar': '',
      'resep': '''
      Bahan-bahan:
      - 500 gr buah pala muda
      - 300 gr gula pasir, 1 liter air, garam

      Langkah-langkah:
      1. Rendam buah dalam air garam 1 jam.
      2. Rebus air & gula, masukkan buah.
      3. Masak hingga kental, tiriskan.
      ''',
    },
    {
      'nama': 'Asinan Cianjur',
      'gambar': '',
      'resep': '''
      Bahan-bahan:
      - Mentimun, nanas, kol iris
      - Cabai, bawang putih, cuka, gula, garam

      Langkah-langkah:
      1. Haluskan cabai & bawang.
      2. Rebus bumbu, siram ke buah.
      3. Sajikan segar.
      ''',
    },
    {
      'nama': 'Dodol Cianjur',
      'gambar': '',
      'resep': '''
      Bahan-bahan:

Tepung ketan: 250 gr
Gula merah: 300 gr (iris tipis atau serut)
Santan kental: 500 ml (dari 1–2 kelapa)
Daun pandan: 2 lembar
Garam: 1/2 sdt
Minyak atau mentega untuk olesan.
      ''',
    },
    {
      'nama': 'Sambel Hejo Cianjur',
      'gambar': '',
      'resep': '''
      Bahan-bahan:
      - 10 cabai hijau besar
      - 3 siung bawang putih
      - 2 butir tomat hijau
      - Garam, terasi, minyak goreng secukupnya

      Langkah-langkah:
      1. Goreng semua bahan hingga layu.
      2. Ulek kasar bersama garam dan terasi.
      3. Sajikan dengan ikan asin dan lalapan.
      ''',
    },
    {
      'nama': 'sate maranggi Cianjur',
      'gambar': '',
      'resep': '''
      Bahan-bahan:

Daging sapi (bagian has atau sandung lamur): 500 gr, potong dadu ± 2 cm
Tusuk sate secukupnya
kecap manis.
      ''',
    },
    {
      'nama': 'Empal Gentong Cianjur',
      'gambar': '',
      'resep': '''
      Bahan-bahan:
      - 500 gram daging sapi
      - 1 liter santan
      - Bumbu halus: bawang merah, bawang putih, kunyit, ketumbar, jahe.
      ''',
    },
    {
      'nama': 'Kue Satu Cianjur',
      'gambar': '',
      'resep': '''
      Bahan-bahan:
      - 250 gram kacang hijau sangrai
      - 150 gram gula halus
      - 1 lembar daun pandan.
      ''',
    },
  ];

  void showResep(
    BuildContext context,
    String nama,
    String resep,
    String gambar,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.black.withOpacity(0.85),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.75,
        maxChildSize: 0.95,
        minChildSize: 0.5,
        builder: (_, controller) => SingleChildScrollView(
          controller: controller,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(gambar, height: 200, fit: BoxFit.cover),
              ),
              const SizedBox(height: 16),
              Text(
                nama,
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                resep,
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  height: 1.6,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close, color: Colors.white),
                label: const Text(
                  'Tutup',
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF203A43),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFFF5E9), Color(0xFFFFE8CC)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: makanan.length,
        itemBuilder: (context, index) {
          final item = makanan[index];
          return TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: Duration(milliseconds: 400 + (index * 100)),
            builder: (context, value, child) => Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, (1 - value) * 15),
                child: child,
              ),
            ),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFD4896C).withOpacity(0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      item['gambar'],
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: 64,
                        height: 64,
                        color: const Color(0xFFFFE8CC),
                        child: const Icon(
                          Icons.fastfood,
                          color: Color(0xFFD4896C),
                          size: 32,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['nama'],
                          style: GoogleFonts.poppins(
                            color: const Color(0xFF8B5A3C),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Resep masakan',
                          style: GoogleFonts.poppins(
                            color: const Color(0xFF9B7E6B),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => showResep(
                      context,
                      item['nama'],
                      item['resep'],
                      item['gambar'],
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD4896C),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                    ),
                    child: Text(
                      'Lihat',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
