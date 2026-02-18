import 'package:flutter/material.dart';
import '../../../theme/theme.dart';
 
import 'download_controler.dart';

class DownloadTile extends StatelessWidget {
  const DownloadTile({super.key, required this.controller});

  final DownloadController controller;

  IconData get _statusIcon {
    switch (controller.status) {
      case DownloadStatus.notDownloaded:
        return Icons.download;
      case DownloadStatus.downloading:
        return Icons.downloading;
      case DownloadStatus.downloaded:
        return Icons.stop;
    }
  }

  bool get _isClickable => controller.status == DownloadStatus.notDownloaded;

  String _progressLabel() {
    final percent = (controller.progress * 100).clamp(0, 100);
    final downloadedSize = controller.ressource.size * controller.progress;
    return '${percent.toStringAsFixed(1)} % completed - '
        '${downloadedSize.toStringAsFixed(1)} of ${controller.ressource.size} MB';
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final showProgress =
            controller.status == DownloadStatus.downloading ||
            controller.status == DownloadStatus.downloaded;

        return GestureDetector(
          onTap: _isClickable ? controller.startDownload : null,
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        controller.ressource.name,
                        style: AppTextStyles.label.copyWith(
                          color: AppColors.text,
                          fontSize: 22,
                        ),
                      ),
                      if (showProgress) ...[
                        const SizedBox(height: 8),
                        Text(
                          _progressLabel(),
                          style: AppTextStyles.label.copyWith(
                            color: AppColors.textLight,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Icon(
                  _statusIcon,
                  size: 28,
                  color:
                      _isClickable ? AppColors.iconNormal : AppColors.iconLight,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
