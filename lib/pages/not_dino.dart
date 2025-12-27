//非恐龍頁面
import 'package:flutter/material.dart';
import 'customButton.dart';

class NotDinoPage extends StatelessWidget {
  const NotDinoPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GridView.count(
        physics: const BouncingScrollPhysics(),
        crossAxisCount: 3,
        childAspectRatio: 1 / 1.4,
        children: const [
          // 1. 白熊龍 nanuqsaurus (白堊紀)
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'nanuqsaurus',
            displayName: '白熊龍',
            dinoinform: 'nanuqsaurus.txt',
          ),

          // 2. 福井獵龍 fukuiraptor (白堊紀)
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'fukuiraptor',
            displayName: '福井獵龍',
            dinoinform: 'fukuiraptor.txt',
          ),

          // 3. 迅猛龍 velociraptor (白堊紀)
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'velociraptor',
            displayName: '迅猛龍',
            dinoinform: 'velociraptor.txt',
          ),

          // 4. 鐮刀龍 therizinosaurus (白堊紀)
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'therizinosaurus',
            displayName: '鐮刀龍',
            dinoinform: 'therizinosaurus.txt',
          ),

          // 5. 雙葉龍 futabasaurus (白堊紀)
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'futabasaurus',
            displayName: '雙葉龍',
            dinoinform: 'futabasaurus.txt',
          ),

          // 6. 霸王龍 t_rex (白堊紀)
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 't_rex',
            displayName: '霸王龍',
            dinoinform: 't_rex.txt',
          ),

          // 7. 風神翼龍 quetzalcoatlus (白堊紀)
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'quetzalcoatlus',
            displayName: '風神翼龍',
            dinoinform: 'quetzalcoatlus.txt',
          ),

          // 8. 食肉牛龍 carnotaurus (白堊紀)
          CustomButton(
            fileRoot: 'cretaceous',
            fileName: 'carnotaurus',
            displayName: '食肉牛龍',
            dinoinform: 'carnotaurus.txt',
          ),

          // 9. 異齒龍 dimetrodon (二疊紀，但如果沒建二疊紀資料夾，先用 cretaceous 或其他有的資料夾)
          // 這裡假設你已經有 permian 資料夾，如果沒有，請記得建立並更新 pubspec.yaml
          CustomButton(
            fileRoot: 'permian',
            fileName: 'dimetrodon',
            displayName: '異齒龍',
            dinoinform: 'dimetrodon.txt',
          ),
        ],
      ),
    );
  }
}