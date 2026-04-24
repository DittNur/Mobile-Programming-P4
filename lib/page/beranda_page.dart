import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';

import 'package:flutter_toast_allert/page/profile_page.dart';
import 'package:flutter_toast_allert/page/show_summary.dart';

import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class GlobalData {
  static String summary = "";
  static String experience = "";
}

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPage();
}

class _BerandaPage extends State<BerandaPage> {
  int currentPage = 0;

  final TextEditingController _summaryController = TextEditingController();
  final TextEditingController _experienceController = TextEditingController();

  @override
  void dispose() {
    _summaryController.dispose();
    _experienceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> page = [_buildContent(context), const ProfilePage()]; 
    
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text("Pertemuan 4"),
      ),
      body: page[currentPage], 
    );
  }

  Widget _buildContent(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Column(
            children: [
              const SizedBox(height: 10),

              TextField(
                controller: _summaryController,
                maxLines: 2, 
                decoration: InputDecoration(
                  labelText: "Summary",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              TextField(
                controller: _experienceController,
                maxLines: 2, 
                decoration: InputDecoration(
                  labelText: "Experience",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 25),

              InkWell(
                onTap: () {
                  SimpleAlertDialog.show(
                    context,
                    assetImagepath: AnimatedImage.confirm,
                    buttonsColor: Colors.green,
                    title: AlertTitleText("Apakah Kamu Yakin?"), 
                    content:AlertContentText("Apakah Kamu Ingin Menambahkan Data!"),
                    onConfirmButtonPressed: (ctx) {
                      
                      GlobalData.summary = _summaryController.text;
                      GlobalData.experience = _experienceController.text;

                      Navigator.pop(ctx);

                      CherryToast.success(
                        inheritThemeColors: true,
                        title: const Text("Berhasil Menambah Data!"),
                        borderRadius: 0,
                      ).show(context);

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ShowSummaryPage(
                            summary: GlobalData.summary,
                            experience: GlobalData.experience,
                          ),
                        ),
                      );
                    },
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(12), 
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Submit", style: TextStyle(fontSize: 15, color: Colors.white))
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),

              InkWell(
                onTap: () {
                  SimpleAlertDialog.show(
                    context,
                    assetImagepath: AnimatedImage.warning,
                    buttonsColor: Colors.green, 
                    title: AlertTitleText("Apakah Kamu Yakin?"), 
                    content: AlertContentText("Apakah Kamu Ingin Menghapus Data"),
                    onConfirmButtonPressed: (ctx) {
                      Navigator.pop(ctx);
                      CherryToast.success(
                        inheritThemeColors: true,
                        title: const Text("Berhasil Menghapus Data!"),
                        borderRadius: 0,
                      ).show(context);
                      
                      _summaryController.clear();
                      _experienceController.clear();
                      GlobalData.summary = "";
                      GlobalData.experience = "";
                    },
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Delete", style: TextStyle(fontSize: 15, color: Colors.white)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),

              InkWell(
                onTap: () {
                  showDialog(
                    context: context, 
                    builder: (context) => AlertDialog(
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(), 
                          child: const Text("Tutup"),
                        ),
                      ],
                      title: const Text("AlertDialog"),
                      contentPadding: const EdgeInsets.all(20),
                      content: const Text("Ini AlertDialog"),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Show Dialog", style: TextStyle(fontSize: 15, color: Colors.white))
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20), 
            ], 
          ),
        ),
      ),
    );
  }
}