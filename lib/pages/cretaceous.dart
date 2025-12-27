//白堊紀頁面
import 'package:flutter/material.dart';
import 'customButton.dart';

class CretaceousPage extends StatelessWidget {
  const CretaceousPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, // 背景色交給 main.dart 控制
      body: GridView.count(
        physics: const BouncingScrollPhysics(),
        crossAxisCount: 3, // 一行三個
        childAspectRatio: 1 / 1.4, // 調整長寬比
        children: const [
          // 1. 副櫛龍 parasaurolophus
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'parasaurolophus',
            displayName: '副櫛龍',
            dinoinform: 'parasaurolophus.txt',
          ),

          // 2. 厚頭龍 pachycephalosaurus
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'pachycephalosaurus',
            displayName: '厚頭龍',
            dinoinform: 'pachycephalosaurus.txt',
          ),

          // 3. 原角龍 protoceratops
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'protoceratops',
            displayName: '原角龍',
            dinoinform: 'protoceratops.txt',
          ),

          // 4. 古魔翼龍 anhanguera
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'anhanguera',
            displayName: '古魔翼龍',
            dinoinform: 'anhanguera.txt',
          ),

          // 5. 埃德蒙頓龍 edmontosaurus
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'edmontosaurus',
            displayName: '埃德蒙頓龍',
            dinoinform: 'edmontosaurus.txt',
          ),

          // 6. 小盜龍 microraptor
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'microraptor',
            displayName: '小盜龍',
            dinoinform: 'microraptor.txt',
          ),

          // 7. 棘龍 spinosaurus
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'spinosaurus',
            displayName: '棘龍',
            dinoinform: 'spinosaurus.txt',
          ),

          // 8. 滄龍 mosasaurus
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'mosasaurus',
            displayName: '滄龍',
            dinoinform: 'mosasaurus.txt',
          ),

          // 9. 甲龍 ankylosaurus
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'ankylosaurus',
            displayName: '甲龍',
            dinoinform: 'ankylosaurus.txt',
          ),
        ],
      ),
    );
  }
}