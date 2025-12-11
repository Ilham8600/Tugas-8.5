import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'news_detail_page.dart';
import '../pages/auth/login_page.dart';
import '../pages/user_page.dart'; // <-- IMPORT USER PAGE

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  bool isGridView = true;
  String selectedCategory = 'All';
  int currentIndex = 0;

  final List<String> categories = [
    'All',
    'Technology',
    'Sports',
    'Business',
    'Entertainment',
    'Health',
    'Food',
    'Movies',
    'Music',
    'Weather',
  ];

  final List<Map<String, String>> newsList = [
    {
      'title':
          'Resmi Meluncur di RI, Berapa Harga iPhone 17 Pro Max di Indonesia?',
      'category': 'Technology',
      'image': 'assets/images/Iphone.jpeg',
      'time': '2 hours ago',
    },
    {
      'title': 'Tumbangkan Liverpool di Anfield, DNA King MU Kembali Terlihat',
      'category': 'Sports',
      'image': 'assets/images/MU.jpeg',
      'time': '2 hours ago',
    },
    {
      'title':
          'Tarik Ulur Utang Whoosh 60 Tahun: China Untung, Indonesia Buntung?',
      'category': 'Business',
      'image': 'assets/images/Wooosh.jpeg',
      'time': '3 hours ago',
    },
    {
      'title':
          'Lompati Seri 16, Xiaomi 17 Siap Bersaing Langsung dengan iPhone 17',
      'category': 'Technology',
      'image': 'assets/images/Xiaomi.jpeg',
      'time': '2 hours ago',
    },
    {
      'title':
          'Real Madrid Bungkam Mulut Fans Barcelona, Puncak Klasemen La Liga Digenggam!',
      'category': 'Sports',
      'image': 'assets/images/ElClasico.jpeg',
      'time': '4 hours ago',
    },
    {
      'title': 'Sempat Rekor, Harga Emas Hari Ini Terjun Bebas!',
      'category': 'Business',
      'image': 'assets/images/Emas.jpeg',
      'time': '2 hours ago',
    },
  ];

  // 🔥 Dialog Logout
  Future<void> showLogoutDialog() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Konfirmasi Logout"),
        content: const Text("Apakah Anda yakin ingin keluar dari akun?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Logout"),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await FirebaseAuth.instance.signOut();

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
        (route) => false,
      );

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Berhasil logout")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NewsFeed'),
        actions: [
          IconButton(
            icon: Icon(isGridView ? Icons.list : Icons.grid_view),
            onPressed: () {
              setState(() {
                isGridView = !isGridView;
              });
            },
          ),

          // 🔥 Tombol Logout
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: showLogoutDialog,
          ),
        ],
      ),
      body: getCurrentPage(),

      // ==================== BOTTOM NAVIGATION ==========================
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: 'Message'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'User'),
        ],
      ),
    );
  }

  // ==================== PAGE ROUTING ==========================
  Widget getCurrentPage() {
    switch (currentIndex) {
      case 0:
        return buildNewsContent();
      case 1:
        return const Center(child: Text('Explore Page'));
      case 2:
        return const Center(child: Text('Messages'));
      case 3:
        return UserPage(); // <-- NAVIGASI KE USER PAGE
      default:
        return buildNewsContent();
    }
  }

  // ==================== NEWS VIEW ==========================
  Widget buildNewsContent() {
    final filteredNews = selectedCategory == 'All'
        ? newsList
        : newsList
              .where((news) => news['category'] == selectedCategory)
              .toList();

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = selectedCategory == category;

                return ChoiceChip(
                  label: Text(category),
                  selected: isSelected,
                  onSelected: (_) {
                    setState(() {
                      selectedCategory = category;
                    });
                  },
                  selectedColor: Colors.blueAccent,
                  backgroundColor: Colors.grey[200],
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: isGridView
                ? buildGridView(filteredNews)
                : buildListView(filteredNews),
          ),
        ],
      ),
    );
  }

  // ==================== GRID VIEW ==========================
  Widget buildGridView(List<Map<String, String>> list) {
    return GridView.builder(
      itemCount: list.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (context, index) {
        final news = list[index];
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => NewsDetailPage(
                  title: news['title']!,
                  category: news['category']!,
                  image: news['image']!,
                  time: news['time']!,
                ),
              ),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                  child: Image.asset(
                    news['image']!,
                    height: 120,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          news['title']!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          news['category']!,
                          style: const TextStyle(
                            color: Colors.blueAccent,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          news['time']!,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ==================== LIST VIEW ==========================
  Widget buildListView(List<Map<String, String>> list) {
    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (context, index) {
        final news = list[index];
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => NewsDetailPage(
                  title: news['title']!,
                  category: news['category']!,
                  image: news['image']!,
                  time: news['time']!,
                ),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5),
              ],
            ),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  news['image']!,
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                news['title']!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    news['category']!,
                    style: const TextStyle(
                      color: Colors.blueAccent,
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    news['time']!,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
