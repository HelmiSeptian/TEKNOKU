import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class VideoPage extends StatelessWidget {
  const VideoPage({super.key});

  final List<Map<String, String>> videos = const [
    {
      'judul': 'Lando Norris pool Laps Mexican GP 2025',
      'url': 'https://youtu.be/-0hB5Y_kje8?si=-drf9xUjX7bdI22P',
      'thumbnail': 'https://img.youtube.com/vi/-0hB5Y_kje8/0.jpg',
    },
    {
      'judul': 'pov : jam pelajaran sekolah meme kucing',
      'url': 'https://youtu.be/zSoBzlXagrk?si=9dy3fj5x1NgbHgpJ',
      'thumbnail': 'https://img.youtube.com/vi/zSoBzlXagrk/0.jpg',
    },
    {
      'judul': 'George Russells Pole Lap 2025 Singapore Grand Prix',
      'url': 'https://youtu.be/L5rRNzhknWM?si=x3QB3G3CojT1KQKr',
      'thumbnail': 'https://img.youtube.com/vi/L5rRNzhknWM/0.jpg',
    },
    {
      'judul': 'Max Verstappens Pole Lap 2025 Azerbaijan Grand Prix',
      'url': 'https://youtu.be/g3kN_YL7bRk?si=2-BH7YUQKKbltkpq',
      'thumbnail': 'https://img.youtube.com/vi/g3kN_YL7bRk/0.jpg',
    },
    {
      'judul': 'Max Verstappens Pole Lap 2025 Italian GP',
      'url': 'https://youtu.be/YzWfXKHNXD8?si=2k5TTw-lBVXUImQV',
      'thumbnail': 'https://img.youtube.com/vi/YzWfXKHNXD8/0.jpg',
    },
    {
      'judul':
          'Oscar Piastri Sets Track Record With Pole Lap 2025 Dutch Grand Prix',
      'url': 'https://youtu.be/qn2FWZj6FIo?si=IGjRVsHdnxK1NNV6',
      'thumbnail': 'https://img.youtube.com/vi/qn2FWZj6FIo/0.jpg',
    },
    {
      'judul': 'Charles Leclercs Pole Lap 2025 Hungarian Grand Prix',
      'url': 'https://youtu.be/B8FvUrfSrBA?si=u7kxyhkFcUXsNKh7',
      'thumbnail': 'https://img.youtube.com/vi/B8FvUrfSrBA/0.jpg',
    },
    {
      'judul': 'Lando Norris Pole Lap 2025 Belgian Grand Prix',
      'url': 'https://youtu.be/R8v0umjH4f0?si=Kh9SiaAR11lJcHjN',
      'thumbnail': 'https://img.youtube.com/vi/R8v0umjH4f0/0.jpg',
    },
    {
      'judul': 'Max Verstappens Pole Lap 2025 British Grand Prix',
      'url': 'https://youtu.be/MXuGxUNoOwQ?si=HRGa5S4NJjbMdH6z',
      'thumbnail': 'https://img.youtube.com/vi/MXuGxUNoOwQ/0.jpg',
    },
    {
      'judul': 'Lando Norris Pole Lap 2025 Austrian Grand Prix',
      'url': 'https://youtu.be/6jPxjV8vHPs?si=ca6MGz2PKhv_QaKD',
      'thumbnail': 'https://img.youtube.com/vi/6jPxjV8vHPs/0.jpg',
    },
  ];

  // Fungsi buka link di YouTube / browser
  Future<void> _launchVideo(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Tidak bisa membuka URL: $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Video',
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF8B5A3C),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF5E9), Color(0xFFFFE8CC)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: GridView.builder(
          padding: const EdgeInsets.fromLTRB(16, 100, 16, 20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 1.5,
          ),
          itemCount: videos.length,
          itemBuilder: (context, index) {
            final video = videos[index];
            return InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => _launchVideo(video['url']!),
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: const Color(0xFFD4896C),
                        width: 2,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.network(
                        video['thumbnail']!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return Container(
                            color: const Color(0xFFFFE8CC),
                            child: const Center(
                              child: CircularProgressIndicator(
                                color: Color(0xFFD4896C),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.black26,
                    ),
                  ),
                  const Center(
                    child: Icon(
                      Icons.play_circle_fill,
                      color: Colors.white,
                      size: 45,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 4,
                        horizontal: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Video ${index + 1}',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                          color: const Color(0xFF8B5A3C),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
