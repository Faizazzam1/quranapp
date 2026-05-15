import 'package:flutter/material.dart';

class SurahDetailView extends StatelessWidget {
  const SurahDetailView({super.key});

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
                  Icon(Icons.arrow_back_ios),

                  Text(
                    "Al - Fatihah",
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                  ),

                  Icon(Icons.menu),
                ],
              ),

              const SizedBox(height: 20),

              /// HEADER
              Container(
                height: 150,
                width: double.infinity,
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: const Color(0xffE7D3BE),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Row(
                  children: [
                    /// TEXT
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Al-Fatihah",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xff5C3D2E),
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            "The Opening",
                            style: TextStyle(color: Colors.brown),
                          ),

                          Spacer(),

                          Text(
                            "7 verses",
                            style: TextStyle(color: Colors.brown),
                          ),

                          Text("Meccan", style: TextStyle(color: Colors.brown)),
                        ],
                      ),
                    ),

                    /// IMAGE
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),

                      child: Image.network(
                        "https://images.unsplash.com/photo-1591604129939-f1efa4d9f7fa?q=80&w=1000&auto=format&fit=crop",
                        width: 110,
                        height: 110,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              /// BISMILLAH
              const Text(
                "﷽",
                style: TextStyle(fontSize: 42, color: Colors.black87),
              ),

              const SizedBox(height: 20),

              /// AYAT LIST
              Expanded(
                child: ListView(
                  children: [
                    ayatCard(
                      number: 1,
                      arabic: "بِسْمِ ٱللَّٰهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ",
                      translation:
                          "Dengan nama Allah Yang Maha Pengasih lagi Maha Penyayang.",
                    ),

                    const SizedBox(height: 16),

                    ayatCard(
                      number: 2,
                      arabic: "ٱلْحَمْدُ لِلَّٰهِ رَبِّ ٱلْعَٰلَمِينَ",
                      translation:
                          "Segala puji bagi Allah, Tuhan seluruh alam.",
                    ),

                    const SizedBox(height: 16),

                    ayatCard(
                      number: 3,
                      arabic: "ٱلرَّحْمَٰنِ ٱلرَّحِيمِ",
                      translation: "Yang Maha Pengasih lagi Maha Penyayang.",
                    ),

                    const SizedBox(height: 16),

                    ayatCard(
                      number: 4,
                      arabic: "مَٰلِكِ يَوْمِ ٱلدِّينِ",
                      translation: "Pemilik hari pembalasan.",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget ayatCard({
    required int number,
    required String arabic,
    required String translation,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: const Color(0xffD9A77C),
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        children: [
          /// TOP
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /// NUMBER
              CircleAvatar(
                radius: 15,
                backgroundColor: Colors.white,

                child: Text(
                  "$number",
                  style: const TextStyle(
                    color: Colors.brown,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              /// ICON
              Row(
                children: const [
                  Icon(Icons.bookmark_border, size: 22, color: Colors.brown),

                  SizedBox(width: 12),

                  Icon(Icons.play_arrow, size: 22, color: Colors.brown),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// ARABIC
          Align(
            alignment: Alignment.centerRight,

            child: Text(
              arabic,
              textAlign: TextAlign.right,

              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                height: 2,
                color: Colors.black87,
              ),
            ),
          ),

          const SizedBox(height: 15),

          /// TRANSLATION
          Text(
            translation,

            style: TextStyle(
              color: Colors.brown[900],
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
