import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> posts = [
      {'image': 'assets/images/ElClasico.jpeg', 'views': '4445'},
      {'image': 'assets/images/Emas.jpeg', 'views': '4445'},
      {'image': 'assets/images/Iphone.jpeg', 'views': '4445'},
      {'image': 'assets/images/MU.jpeg', 'views': '4445'},
      {'image': 'assets/images/Wooosh.jpeg', 'views': '4445'},
      {'image': 'assets/images/Xiaomi.jpeg', 'views': '4445'},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Row(
          children: [
            Text(
              'cnn.indo',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 4),
            Icon(Icons.verified, color: Colors.blue, size: 18),
          ],
        ),
        actions: const [
          Icon(Icons.info_outline, color: Colors.black),
          SizedBox(width: 16),
        ],
      ),

      // Isi halaman profil
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 15),
            const CircleAvatar(
              radius: 45,
              backgroundImage: AssetImage('assets/images/cnn.png'),
            ),
            const SizedBox(height: 10),
            const Text(
              "CNN Indonesia",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Text("640", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("Post", style: TextStyle(color: Colors.grey)),
                  ],
                ),
                SizedBox(width: 30),
                Column(
                  children: [
                    Text("920K", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("Followers", style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 15),

            // Tombol message & follow
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton(onPressed: () {}, child: const Text("Message")),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("Follow"),
                ),
              ],
            ),
            const SizedBox(height: 15),

            // Icon navigasi (grid & reels)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                Icon(Icons.grid_on, color: Colors.black),
                Icon(Icons.video_collection_outlined, color: Colors.grey),
              ],
            ),
            const SizedBox(height: 10),

            // GridView konten CNN
            GridView.builder(
              padding: const EdgeInsets.all(4),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
              ),
              itemCount: posts.length,
              itemBuilder: (context, index) {
                return Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Image.asset(
                      posts[index]['image']!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.remove_red_eye,
                            color: Colors.white,
                            size: 12,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            posts[index]['views']!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
