import 'package:flutter/material.dart';
import 'package:flutter_application_1/firstpage.dart';

class HomePage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 220, 254, 255),
      appBar: AppBar(
        title: Text("ホーム"),
      ),
      body: Center(
        child: Column(
          children: [
            Text("今日の天気： 晴れ"),
            TextButton(
              child: Text("1ページ目に遷移する"),
              onPressed: (){
                // （1） 指定した画面に遷移する
                Navigator.push(context, MaterialPageRoute(
                  // （2） 実際に表示するページ(ウィジェット)を指定する
                  builder: (context) => FirstPage()
                ));
              },
            ),
            Text("日光を浴びよう！")
        ],)
      ),
    );
  }
}