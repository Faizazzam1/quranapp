import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F4F2),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              /// APPBAR
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Icon(Icons.menu),
                  Text(
                    "Al Quran",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  Icon(Icons.search),
                ],
              ),

              const SizedBox(height: 30),

              /// LAST READ
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Last Read",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                height: 80,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    lastReadCard("AL-Baqarah", "Ayat : 286"),
                    lastReadCard("AL-Mutahanah", "Ayat : 7"),
                    lastReadCard("AL-Mulk", "Ayat : 30"),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// TAB MENU
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: const Color(0xff9B755A),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    tabItem("Surat", true),
                    tabItem("Page", false),
                    tabItem("Juz", false),
                    tabItem("Hizb", false),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// LIST SURAH
              Expanded(
                child: Obx(
                  () => ListView.builder(
                    itemCount: controller.surahList.length,
                    itemBuilder: (context, index) {
                      final surah = controller.surahList[index];

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                        ),

                        child: Row(
                          children: [
                            /// NUMBER
                            CircleAvatar(
                              backgroundColor: const Color(0xff7A5C3E),
                              child: Text(
                                "${surah['id']}",
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),

                            const SizedBox(width: 15),

                            /// TITLE
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    surah['name'].toString(),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    "${surah['ayat']} | ${surah['type']}",
                                    style: TextStyle(
                                      color: Colors.grey[600],
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            /// ARABIC
                            Text(
                              "الفاتحة",
                              style: TextStyle(color: Colors.grey[700]),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget lastReadCard(String title, String ayat) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xffEFE1D4),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title),
          const Spacer(),
          Text(ayat, style: TextStyle(color: Colors.grey[700], fontSize: 12)),
        ],
      ),
    );
  }

  Widget tabItem(String title, bool active) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: active ? const Color(0xff9B755A) : Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
