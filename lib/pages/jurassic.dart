//侏儸紀頁面
import 'package:flutter/material.dart';
import 'customButton.dart'; // 引入您的按鈕元件

class JurassicPage extends StatelessWidget {
  const JurassicPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, // 背景色交給 main.dart 控制
      body: GridView.count(
        physics: const BouncingScrollPhysics(),
        crossAxisCount: 3, // 一行三個
        childAspectRatio: 1 / 1.4, // 調整長寬比
        children: const [
          // 1. 劍龍 stegosaurus (侏儸紀)
          CustomButton(
            fileRoot: 'jurassic',
            fileName: 'stegosaurus',
            displayName: '劍龍',
            dinoinform: 'stegosaurus.txt',
          ),

          // 2. 異特龍 allosaurus (侏儸紀)
          CustomButton(
            fileRoot: 'jurassic',
            fileName: 'allosaurus',
            displayName: '異特龍',
            dinoinform: 'allosaurus.txt',
          ),

          // 3. 腕龍 brachiosaurus (侏儸紀)
          CustomButton(
            fileRoot: 'jurassic',
            fileName: 'brachiosaurus',
            displayName: '腕龍',
            dinoinform: 'brachiosaurus.txt',
          ),

          // 4. 蛇頸龍 plesiosaurus (侏儸紀)
          CustomButton(
            fileRoot: 'jurassic',
            fileName: 'plesiosaurus',
            displayName: '蛇頸龍',
            dinoinform: 'plesiosaurus.txt',
          ),

          // 5. 角鼻龍 ceratosaurus (侏儸紀)
          CustomButton(
            fileRoot: 'jurassic',
            fileName: 'ceratosaurus',
            displayName: '角鼻龍',
            dinoinform: 'ceratosaurus.txt',
          ),

          // 6. 魚龍 ichthyosaurus (侏儸紀)
          CustomButton(
            fileRoot: 'jurassic',
            fileName: 'ichthyosaurus',
            displayName: '魚龍',
            dinoinform: 'ichthyosaurus.txt',
          ),

          // --- 以下是你原本歸類在 cretaceous (白堊紀) 的恐龍 ---

          // 7. 三角龍 triceratops (白堊紀)
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'triceratops',
            displayName: '三角龍',
            dinoinform: 'triceratops.txt',
          ),

          // 8. 傷齒龍 troodon (白堊紀)
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'troodon',
            displayName: '傷齒龍',
            dinoinform: 'troodon.txt',
          ),

          // 9. 冠恐鳥 gastornis (雖然是新生代鳥類，但我照你原本的設定放 cretaceous)
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'gastornis',
            displayName: '冠恐鳥',
            dinoinform: 'gastornis.txt',
          ),
        ],
      ),
    );
  }
}