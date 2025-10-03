import 'package:flutter/material.dart';
import '../models/activity.dart';
import '../models/activity_type.dart';
import '../widgets/activity_card.dart';
import 'add_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  ActivityType _selectedType = ActivityType.all;

  // ✅ ใช้กิจกรรมเดิมที่คุณสร้างไว้แล้ว
  final List<Activity> _activities = [
    Activity(
      title: "แข่งขันวัวลานเมืองเพชร",
      detail: "กิจกรรมกีฬาพื้นบ้าน",
      imageUrl: "https://www.khaosod.co.th/wpapp/uploads/2024/05/nyst2.jpg",
      location: "สนามกีฬาวัวลานเพชรบุรี",
      type: ActivityType.sport,
      dateTime: DateTime(2025, 8, 10, 16, 0),
    ),
    Activity(
      title: "งานพระนครคีรี",
      detail: "งานพระนครคีรีเพชรบุรี",
      imageUrl: "https://cms.dmpcdn.com/travel/2025/02/20/0ca11ce0-ef42-11ef-8cfe-1911287b4650_webp_original.webp",
      location: "เขาวังพระนครคีรี",
      type: ActivityType.academic,
      dateTime: DateTime(2025, 7, 20, 9, 0),
    ),
    Activity(
      title: "เวิร์คช็อป Flutter",
      detail: "เรียนรู้การสร้าง Mobile App ด้วย Flutter",
      imageUrl: "https://www.techtalkthai.com/wp-content/uploads/2022/02/flutter-banner.png",
      location: "ห้องปฏิบัติการคอมพิวเตอร์",
      type: ActivityType.academic,
      dateTime: DateTime(2025, 7, 25, 13, 30),
    ),
    Activity(
      title: "บำเพ็ญประโยชน์",
      detail: "ทำความสะอาดวัด",
      imageUrl: "https://www.ssd.go.th/wp-content/uploads/2023/08/1898802_0-1024x576.jpg",
      location: "วัดเขาเต่า",
      type: ActivityType.volunteer,
      dateTime: DateTime(2025, 5, 2, 12, 30),
    ),
    Activity(
      title: "เทศการกินหอยดูนกตกหมึก",
      detail: "ช่วยชาวประมง",
      imageUrl: "https://lh6.googleusercontent.com/proxy/vYOrq1ghizXeFNINhnhZ-pxmxi_A8Mm4579x9FUUOWFuRcQ2yoakm5uTUSsQJjfPHypI76eu9kaUP2qn8nlhoUxbcN9wJqqRxCqbfEagbofe_tsqFsJUT2FuwLaJrLcHYt4x",
      location: "จุดชมวิวชะอะ",
      type: ActivityType.social,
      dateTime: DateTime(2025, 3, 5, 8, 30),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedType == ActivityType.all
        ? _activities
        : _activities.where((a) => a.type == _selectedType).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("RMUTR Activities")),
      body: Column(
        children: [
          // Filter bar
          SizedBox(
            height: 70,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: ActivityType.values.map((t) {
                return GestureDetector(
                  onTap: () => setState(() => _selectedType = t),
                  child: Container(
                    width: 80,
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          t.icon,
                          size: 28,
                          color: _selectedType == t
                              ? Colors.deepPurple
                              : Colors.grey,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          t.label,
                          style: TextStyle(
                            fontSize: 12,
                            color: _selectedType == t
                                ? Colors.deepPurple
                                : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          // Activities
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, i) => ActivityCard(activity: filtered[i]),
            ),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newAct = await Navigator.push(
            context,
            MaterialPageRoute(builder: (c) => const AddActivityPage()),
          );
          if (newAct != null && newAct is Activity) {
            setState(() => _activities.add(newAct));
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
