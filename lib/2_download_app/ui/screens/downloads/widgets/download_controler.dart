import 'package:flutter/material.dart';

class Ressource {
  final String name;
  final int size;   

  Ressource({required this.name, required this.size}); 
}

enum DownloadStatus { notDownloaded, downloading, downloaded }

class DownloadController extends ChangeNotifier {
  
  DownloadController(this.ressource);

  
  Ressource ressource;
  DownloadStatus _status = DownloadStatus.notDownloaded;
  double _progress = 0.0;         // 0.0 → 1.0

  
  DownloadStatus get status => _status;
  double get progress => _progress;

 
  void startDownload() async {
    
    if (_status != DownloadStatus.notDownloaded) return;

    
    _status = DownloadStatus.downloading;
    _progress = 0.0;
    notifyListeners();

    
    for (int i = 1; i <= 10; i++) {
      await Future.delayed(const Duration(milliseconds: 1000));
      _progress = i / 10;
      notifyListeners();
    }

   
    _status = DownloadStatus.downloaded;
    _progress = 1.0;
    notifyListeners();
  }
}


