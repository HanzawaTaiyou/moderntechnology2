import 'package:flutter/material.dart';
import 'package:flutter_application_1/MainPageWidget.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFB5FFFF), Color(0xFFEFFFFF)],
          ),
        ),

        child: Stack(
          children: [
            Positioned(
              top: 40,
              left: 20,
              child: Text("現在の天気：", style: TextStyle(fontSize: 18)),
            ),
            Positioned(
              top: 60,
              right: 15,
              child: Text("08:30", style: TextStyle(fontSize: 60)),
            ),
            Positioned(
              top: 18,
              right: 15,
              child: Text("2027/01/01(金)", style: TextStyle(fontSize: 26)),
            ),
            Positioned(
              top: 65,
              left: 15,
              child: Text("🌤️", style: TextStyle(fontSize: 125)),
            ),
            Positioned(
              top: 256,
              left: 16,
              right: 16,
              height: 300,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 22, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.black, width: 1.5),
                  borderRadius: BorderRadius.circular(36),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("32日連続🔺", style: TextStyle(fontSize: 20)),

                    Center(
                      child: Text("累計サンパワー", style: TextStyle(fontSize: 24)),
                    ),

                    SizedBox(height: 16),

                    Center(child: Text("280p", style: TextStyle(fontSize: 34))),

                    SizedBox(height: 20),

                    Text("Lv.5", style: TextStyle(fontSize: 20)),

                    SizedBox(height: 5),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: Stack(
                        children: [
                          Container(
                            height: 33,
                            width: double.infinity,
                            color: Colors.black,
                          ),

                          FractionallySizedBox(
                            widthFactor: 0.85,
                            child: Container(
                              height: 33,
                              color: Color(0xFFFFB900),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "次のレベルまで 20p",
                        style: TextStyle(fontSize: 14, color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 2,
              left: 7,
              right: 12,
              height: 52,
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFFFF80), Color(0xFFFFD500)],
                  ),
                  border: Border.all(color: Colors.deepOrange, width: 1.5),
                  borderRadius: BorderRadius.circular(23),
                ),
                child: Text(
                  "日光を浴びる",
                  style: TextStyle(
                    fontSize: 23,
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            Positioned(
              bottom: 50,
              right: 30,
              child: TextButton(
                child: Text("今日のミッションへ"),
                onPressed: () {
                  // （1） 指定した画面に遷移する
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      // （2） 実際に表示するページ(ウィジェット)を指定する
                      builder: (context) => MainPageWidget(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
