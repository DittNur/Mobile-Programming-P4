import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_toast_allert/main.dart';
import 'package:flutter_toast_allert/page/profile_page.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPage();
}

class _BerandaPage extends State<BerandaPage> {
  List<Widget> _page = [BerandaPage(), ProfilePage()]; 

  int currentPage = 0;

  @override
  Widget build(BuildContext context){
    _page = [_buildContent(context),ProfilePage(),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text("Pertemuan 4"),
      ),
      body: _page[currentPage], 
    );
  }
  Widget _buildContent(BuildContext context) {
    return Center(
      child: Column(
        children: [
          SizedBox(height: 10),
          InkWell(
            onTap: (){
              SimpleAlertDialog.show(
                context,
                assetImagepath: AnimatedImage.confirm,
                buttonsColor: Colors.green,
                title: AlertTitleText("Apakah Kamu Yakin?"), 
                content: AlertContentText("Apakah Kamu Ingin Menambahkan Data!"),
                onConfirmButtonPressed: (ctx){
                  CherryToast.success(
                    inheritThemeColors: true,
                    title: Text("Berhasil Menambah Data!"),
                    borderRadius: 0,
                  ).show(context);
                  Navigator.pop(context);
                },
              );
            },
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Submit", style: TextStyle(fontSize: 15, color: Colors.white))
                ],
              ),
            ),
          ),
          SizedBox(height: 10),
          InkWell(
            onTap: () {
              SimpleAlertDialog.show(
                context,
                assetImagepath: AnimatedImage.warning,
                buttonsColor: Colors.green, 
                title: AlertTitleText("Apakah Kamu Yakin?"), 
                content: AlertContentText("Apakah Kamu Ingin Menghapus Data"),
                onConfirmButtonPressed: (ctx) {
                  CherryToast.success(
                    inheritThemeColors: true,
                    title: Text("Berhasil Menghapus Data!"),
                    borderRadius: 0,
                  ).show(context);
                  Navigator.pop(context);
                },
              );
            },
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Delete", style: TextStyle(fontSize: 15, color: Colors.white)),
                ],
              ),
            ),
          ),
          SizedBox(height: 10),
          InkWell(
            onTap: () {
              showDialog(
                context: context, 
                builder: (context) => AlertDialog(
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(), 
                      child: Text("Tutup"),
                    ),
                  ],
                  title: Text("AlertDialog"),
                  contentPadding: EdgeInsets.all(20),
                  content: Text("Ini AlertDialog"),
                ),
              );
            },
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Show Dialog", style: TextStyle(fontSize: 15, color: Colors.white))
                ],
              ),
            ),
          ),
        ], 
      ),
    );
  }
}