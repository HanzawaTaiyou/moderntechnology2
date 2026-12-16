import 'package:flutter/material.dart';
import 'package:flutter_application_1/homepage.dart';
import 'list/MissionListView.dart';
import 'detail/MissionDetail.dart';

class MainPageWidget extends StatefulWidget{

  @override
  State<StatefulWidget> createState() {
    return _MainPageWidget();
  }

}
class _MainPageWidget extends State<MainPageWidget>{

  bool _isSelectedItem = false;

  // 詳細画面を表示する
  void openDetail(){
    setState(() {
      _isSelectedItem = true;
    });
  }
  // 詳細画面を消す
  void closeDetail(){
    setState(() {
      _isSelectedItem = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ホーム"),
      ),
      body: Column(
        children: [
          TextButton(
            child: Text("ホームへ戻る"),
            onPressed: (){
              // （1） 指定した画面に遷移する
              Navigator.push(context, MaterialPageRoute(
                // （2） 実際に表示するページ(ウィジェット)を指定する
                builder: (context) => HomePage()
              )
              );
            },
          ),

          Expanded(
            child: MissionListView(openDetail),
          ),
          if (_isSelectedItem)
            MissionDetail(closeDetail)
        ],
      ),
    );
  }
}