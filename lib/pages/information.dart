import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:url_launcher/url_launcher.dart';

class DinoInfoPage extends StatefulWidget {
  final String dinoName;        // 英文檔名 (例如: t_rex)
  final String dinoEra;         // 資料夾/時期 (例如: jurassic)
  final String dinoTxtFileName; // 文字檔名 (例如: t_rex.txt)
  final String dinoDisplayName; // 中文標題 (例如: 暴龍)

  const DinoInfoPage({
    Key? key,
    required this.dinoName,
    required this.dinoEra,
    required this.dinoTxtFileName,
    this.dinoDisplayName = '',
  }) : super(key: key);

  @override
  State<DinoInfoPage> createState() => _DinoInfoPageState();
}

class _DinoInfoPageState extends State<DinoInfoPage> {
  String _description = "載入中...";
  String _wikiUrl = "";
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAllData();
  }

  // 同時讀取介紹文字和網址檔案
  Future<void> _loadAllData() async {
    try {
      // 1. 讀取介紹文字 (assets/txt/時期/檔名)
      String txtPath = 'assets/txt/${widget.dinoTxtFileName}';
      String descContent = await rootBundle.loadString(txtPath);

      // 2. 讀取網址 (assets/url/時期/檔名)
      // 注意：這假設你的 url 資料夾結構跟 txt 一樣
      String urlPath = 'assets/url/${widget.dinoTxtFileName}';
      String urlContent = "";
      try {
        urlContent = await rootBundle.loadString(urlPath);
      } catch (e) {
        print("找不到網址檔案: $urlPath"); // 如果沒網址檔，就留空
      }

      if (mounted) {
        setState(() {
          _description = descContent;
          _wikiUrl = urlContent.trim(); // 去除多餘空白或換行
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _description = "找不到資料檔案。";
          _isLoading = false;
        });
      }
    }
  }

  // 開啟網頁
  Future<void> _launchUrl() async {
    if (_wikiUrl.isEmpty) return;
    final Uri url = Uri.parse(_wikiUrl);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('無法開啟網址 $_wikiUrl');
    }
  }

  @override
  Widget build(BuildContext context) {
    final String imagePath = 'assets/dinosaur/${widget.dinoName}.jpg';
    final String titleToShow = widget.dinoDisplayName.isNotEmpty
        ? widget.dinoDisplayName
        : widget.dinoName;

    return Scaffold(
      body: Stack(
        children: [
          Container(color: const Color(0xFFF5F5F5)),
          Column(
            children: [
              AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.pop(context),
                ),
                title: Text(titleToShow, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                centerTitle: true,
              ),

              // 圖片區
              Expanded(
                flex: 5,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        imagePath,
                        fit: BoxFit.contain,
                        errorBuilder: (ctx, err, stack) => Center(
                          child: Image.asset(
                              'assets/png/${widget.dinoEra}/${widget.dinoName}.png',
                              fit: BoxFit.contain
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // 文字與連結區
              Expanded(
                flex: 4,
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: _isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Text(
                            _description,
                            style: const TextStyle(fontSize: 18, height: 1.5),
                          ),
                        ),
                      ),
                      if (_wikiUrl.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: InkWell(
                            onTap: _launchUrl,
                            child: const Text(
                              '查看維基百科更多資訊',
                              style: TextStyle(
                                color: Colors.blue,
                                decoration: TextDecoration.underline,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}