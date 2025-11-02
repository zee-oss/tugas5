import 'package:flutter/material.dart';
import 'detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Daftar Produk Apple',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> products = [
      {
        'title': 'iPhone X',
        'description':
            'iPhone X memperkenalkan revolusi desain Apple dengan layar Super Retina OLED 5.8 inci tanpa tombol Home. Mengusung Face ID sebagai metode keamanan utama dan prosesor A11 Bionic yang sangat efisien. Desain kaca dan baja tahan karat membuatnya tampak elegan dan futuristik.',
        'image':
            'https://images.unsplash.com/photo-1516245556508-7d60d4ff0f39?auto=format&fit=crop&q=60&w=500',
      },
      {
        'title': 'iPhone 11',
        'description':
            'iPhone 11 dilengkapi dengan sistem kamera ganda ultra wide dan wide yang mampu menghasilkan foto luar biasa bahkan di kondisi minim cahaya. Didukung chip A13 Bionic untuk performa tinggi dan efisiensi daya. Tersedia dalam berbagai warna menarik dengan ketahanan air IP68.',
        'image':
            'https://images.unsplash.com/photo-1574719128055-f4f84a835363?auto=format&fit=crop&q=60&w=500',
      },
      {
        'title': 'iPhone 12',
        'description':
            'iPhone 12 menghadirkan desain flat edge yang elegan serta dukungan jaringan 5G pertama kali di lini iPhone. Layar Super Retina XDR dan chip A14 Bionic memastikan pengalaman visual dan performa terbaik. Perlindungan Ceramic Shield menjadikannya empat kali lebih tahan jatuh.',
        'image':
            'https://images.unsplash.com/photo-1621939703744-9b75e3f7ff0e?auto=format&fit=crop&q=60&w=500',
      },
      {
        'title': 'iPhone 13',
        'description':
            'iPhone 13 hadir dengan kamera yang ditingkatkan untuk menghasilkan foto lebih detail dan video sinematik dengan mode Cinematic Mode. Chip A15 Bionic membuat kinerja lebih cepat dan efisien, sementara daya tahan baterainya jauh lebih lama dibanding generasi sebelumnya.',
        'image':
            'https://images.unsplash.com/photo-1635775844900-706fa4015ed7?auto=format&fit=crop&q=60&w=500',
      },
      {
        'title': 'MacBook Pro M1',
        'description':
            'MacBook Pro M1 menghadirkan lompatan besar dalam performa dengan chip Apple Silicon generasi pertama. M1 menghadirkan kombinasi CPU, GPU, dan Neural Engine dalam satu chip, memberikan efisiensi daya luar biasa dan performa tinggi untuk kebutuhan profesional. Desain tetap ramping dengan layar Retina dan daya tahan baterai hingga 20 jam.',
        'image':
            'https://images.unsplash.com/photo-1636565446910-ae75200f5b07?auto=format&fit=crop&q=60&w=500',
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Produk Apple')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: ListTile(
              leading: Image.network(
                product['image']!,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
              title: Text(product['title']!),
              subtitle: Text(
                product['description']!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(
                      title: product['title']!,
                      description: product['description']!,
                      imageUrl: product['image']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
