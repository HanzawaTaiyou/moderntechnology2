import 'package:flutter/material.dart';
import 'MissionListItem.dart';

class MissionListView extends StatelessWidget{

  Function onPressed;
  MissionListView(this.onPressed);

  @override
  Widget build(BuildContext context) {
    return Container(
        color: Colors.white,
        child: listViewBuilder()
    );
  }

  Widget buildListView(){
    return ListView(
      children: [
        MissionListItem(onPressed),
        MissionListItem(onPressed),
        MissionListItem(onPressed),
      ],
    );
  }


  //  データの個数に従って、表示する場合
  final items = [0,1,2,3,4,5,6];

  Widget listViewBuilder(){
    return ListView.builder(
      itemCount: items.length,
        itemBuilder: (BuildContext context, int index) {
          return MissionListItem(onPressed);
        }
    );
  }
}