import 'package:flutter/material.dart';
import 'package:flutter_application_1/MainPageWidget.dart';

class HomePage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 220, 254, 255),
      appBar: AppBar(
        title: Text("ホーム"),
      ),
      body: Center(
        child: Stack(
          children: [
            Positioned(
              top: 50,
              left: 30,
              child:Text("今日の天気： 晴れ"),
            ),
            Positioned(
              top: 150,
              left: 100,
              child:Text("日光を浴びよう！"),
            ),
            Positioned(
              bottom: 80,
              left: 10,
              width: MediaQuery.of(context).size.width - 10,
              child:ElevatedButton(
                child: Text("日光を浴びる"),
                onPressed: () {
                  print("ボタンが押された！");
                },
              ),
            ),
            
            Positioned(
              bottom: 50,
              right: 30,
              child:TextButton(
                child: Text("今日のミッションへ"),
                  onPressed: (){
                    // （1） 指定した画面に遷移する
                    Navigator.push(context, MaterialPageRoute(
                    // （2） 実際に表示するページ(ウィジェット)を指定する
                    builder: (context) => MainPageWidget()
                    )
                  );
                },
              ),
            ),
        ],)
      ),
    );
  }
}