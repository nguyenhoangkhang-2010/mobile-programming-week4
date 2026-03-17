import 'package:flutter/material.dart';

class MusicUI extends StatelessWidget {
  const MusicUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffEDEDED),

      appBar: AppBar(
        backgroundColor: const Color(0xffEDEDED),
        elevation: 0,
        centerTitle: true,
        leading: _iconBox(
          Icons.arrow_back,
          onTap: (){
            Navigator.pop(context);
          }
        ),
        title: const Text(
          "PLAYLIST",
          style: TextStyle(
            color: Colors.black,
            letterSpacing: 2,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: _iconBox(Icons.menu),
          )
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      "assets/images/music.jpg",
                      height: 400,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Kota The Friend",
                            style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            "Birdie",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const Icon(Icons.favorite, color: Colors.red)
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("0:00"),
                Row(
                  children: [
                    Icon(Icons.shuffle),
                    SizedBox(width: 20),
                    Icon(Icons.repeat),
                  ],
                ),
                Text("4:22"),
              ],
            ),

            const SizedBox(height: 10),

            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: 0.4,
                minHeight: 8,
                backgroundColor: Colors.grey[300],
                valueColor:
                    const AlwaysStoppedAnimation<Color>(Colors.green),
              ),
            ),

            const SizedBox(height: 30),

            Row(
              children: [

                Expanded(
                  child: _controlButton(Icons.skip_previous),
                ),

                const SizedBox(width: 15),

                Expanded(
                  flex: 2, // nút giữa to hơn
                  child: _controlButton(Icons.play_arrow, size: 40, isMain: true),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: _controlButton(Icons.skip_next),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _iconBox(IconData icon, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Colors.black),
      ),
    );
  }

  Widget _controlButton(IconData icon,
    {double size = 28, bool isMain = false}) {
    return Container(
      padding: EdgeInsets.all(isMain ? 20 : 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Icon(icon, size: size),
      ),
    );
  }
}