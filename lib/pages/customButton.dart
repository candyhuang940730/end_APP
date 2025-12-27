import 'package:flutter/material.dart';
import './information.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    Key? key,
    required this.fileRoot,    // 英文資料夾名 (例如: jurassic)
    required this.fileName,    // 英文檔名 (例如: t_rex)
    required this.displayName, // 中文顯示名稱 (例如: 暴龍)
    required this.dinoinform,  // txt 檔名 (例如: t_rex.txt)
  }) : super(key: key);

  final String fileRoot;
  final String fileName;
  final String displayName;
  final String dinoinform;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(15.0),
          onTap: () {
            // 直接跳轉，不需要在這邊查網址了
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DinoInfoPage(
                  dinoName: fileName,
                  dinoEra: fileRoot,
                  dinoTxtFileName: dinoinform,
                  dinoDisplayName: displayName,
                ),
              ),
            );
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: _ResponsiveDinoImage(
                    root: fileRoot,
                    name: fileName,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0, left: 4.0, right: 4.0),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    displayName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 圖片載入邏輯維持不變
class _ResponsiveDinoImage extends StatelessWidget {
  final String root;
  final String name;

  const _ResponsiveDinoImage({
    Key? key,
    required this.root,
    required this.name,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String genericName = name.replaceAll(RegExp(r'[0-9]'), '');

    return Image.asset(
      'assets/$root/$name.png',
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return Image.asset(
          'assets/$root/$genericName.png',
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return Image.asset(
              'assets/$root/$name.jpg',
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.broken_image, size: 30, color: Colors.grey);
              },
            );
          },
        );
      },
    );
  }
}