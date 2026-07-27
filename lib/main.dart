import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              searchBarWidget(),
              const SizedBox(height: 16),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Trending Restaurant",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF222455)),
                  ),
                  Text(
                    "See All (45)",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF6E7FAA)),
                  )
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 250,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    trendigResult(),
                    trendigResult(),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Categories",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF222455)),
                  ),
                  Text(
                    "See All (45)",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF6E7FAA)),
                  )
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    categoryCell("Italian"),
                    categoryCell("Chinese"),
                    categoryCell("Mexican"),
                    categoryCell("Indian"),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Friends",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF222455)),
                  ),
                  Text(
                    "See All (20)",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF6E7FAA)),
                  )
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 80,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    friendCell(),
                    friendCell(),
                    friendCell(),
                    friendCell(),
                    friendCell(),
                    friendCell(),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget searchBarWidget() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(15)),
        border: Border.all(color: const Color(0xFFEBEBEB)),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Find Restaurants",
          border: InputBorder.none,
          prefixIcon: SizedBox(
            width: 18,
            height: 18,
            child: Center(
              child: SvgPicture.asset(
                "web/icons/search.svg",
                colorFilter: const ColorFilter.mode(Colors.grey, BlendMode.srcIn),
                width: 18,
                height: 18,
              ),
            ),
          ),
          suffixIcon: SizedBox(
            width: 18,
            height: 18,
            child: Center(
              child: SvgPicture.asset(
                "web/icons/filter.svg",
                colorFilter: const ColorFilter.mode(Colors.grey, BlendMode.srcIn),
                width: 18,
                height: 18,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget trendigResult() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        clipBehavior: Clip.antiAlias,
        width: 300,
        height: 250,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 12)],
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                "web/icons/category (1).jpg",
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey[300]),
              ),
            ),
            Positioned(
              top: 8,
              left: 8,
              right: 8,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      child: Text("Open", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      child: Row(
                        children: [
                          SvgPicture.asset("web/icons/star (1).svg", width: 14, height: 14),
                          const SizedBox(width: 4),
                          const Text("4.5", style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(12),
                color: Colors.white,
                child: Row(
                  children: [
                    const Text(
                      "Happy Bones",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF222455)),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(colors: [Color(0xFFFFBC48), Color(0xFFFF5673)]),
                      ),
                      child: const Text("Italian", style: TextStyle(color: Colors.white, fontSize: 12)),
                    ),
                    const SizedBox(width: 8),
                    // العنصر الجديد بتدرج أزرق
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(colors: [Color(0xFF48A1FF), Color(0xFF0056FF)]),
                      ),
                      child: const Text("1.2 KM", style: TextStyle(color: Colors.white, fontSize: 12)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget categoryCell(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          image: const DecorationImage(
            image: AssetImage("web/icons/category (1).jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withOpacity(0.1),
                Colors.black.withOpacity(0.7),
              ],
            ),
          ),
          child: Center(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget friendCell() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: CircleAvatar(
        radius: 35,
        backgroundColor: Color(0xFFF6F6F6),
        child: Icon(Icons.person, color: Color(0xFF6E7FAA), size: 35),
      ),
    );
  }
}
