import 'package:flutter/material.dart';
import 'profile_page.dart'; // Import halaman profil

class NewsDetailPage extends StatelessWidget {
  final String title;
  final String category;
  final String image;
  final String time;

  const NewsDetailPage({
    super.key,
    required this.title,
    required this.category,
    required this.image,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 250,
            backgroundColor: Colors.black,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(
                image,
                fit: BoxFit.cover,
                width: double.infinity,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.broken_image, size: 100),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [    
                  GestureDetector(
                    onTap: () {
                      // Navigasi ke halaman profil CNN
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ProfilePage()),
                      );
                    },
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: 16,
                          backgroundImage: AssetImage('assets/images/cnn.png'),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'posted by CNN Indonesia',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        const Spacer(),
                        OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            side: const BorderSide(color: Colors.blue),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          onPressed: () {},
                          child: const Text(
                            'Follow',
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Judul berita
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Waktu dan kategori
                  Row(
                    children: [
                      Text(
                        time,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(Icons.circle, size: 4, color: Colors.grey),
                      const SizedBox(width: 6),
                      Chip(
                        label: Text(category),
                        backgroundColor: Colors.black,
                        labelStyle: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                        padding: EdgeInsets.zero,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Subjudul
                  const Text(
                    "We’re gonna go hard",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),

                  // Isi berita
                  const Text(
                    "Jakarta, CNN Indonesia - Manchester United berhasil menumbangkan Liverpool dengan skor 2-1 dalam laga lanjutan Liga Inggris, Minggu (20/10/2025). Kemenangan dramatis ini tidak hanya mengakhiri rekor buruk Setan Merah di Anfield yang telah berlangsung sejak 2016, tetapi juga memperlihatkan kembali DNA King yang menjadi ciri khas mereka. "
                    "‘feel like a rollercoaster’. The Sheffield metal titans were today confirmed "
                    "to be topping the bill for the first time at the legendary twin-site event, "
                    "along with fellow headliners Arctic Monkeys and Halsey.\n\n"
                    "Bring Me The Horizon have become one of the biggest rock bands of the modern era, "
                    "and their upcoming performance is expected to deliver a show filled with energy, "
                    "emotion, and innovation that fans will remember for years.",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Gambar tambahan
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(image, fit: BoxFit.cover),
                  ),
                  const SizedBox(height: 20),

                  // Tombol Read More
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.arrow_forward_ios, size: 16),
                      label: const Text("Read More"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
