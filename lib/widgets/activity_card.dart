import 'package:cetmidtest149/models/activity_type.dart';
import 'package:flutter/material.dart';
import '../models/activity.dart';
import 'package:intl/intl.dart';

class ActivityCard extends StatelessWidget {
  final Activity activity;

  const ActivityCard({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // รูปภาพกิจกรรม
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              activity.imageUrl,
              width: double.infinity,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),

          // เนื้อหาการ์ด
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // หัวข้อกิจกรรม
                Text(
                  activity.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 4),

                // รายละเอียดสั้น
                Text(
                  activity.detail,
                  style: const TextStyle(color: Colors.black54, fontSize: 13),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 8),

                // ประเภท + วันเวลา
                Row(
                  children: [
                    Icon(Icons.category,
                        size: 16, color: Colors.deepPurple.shade400),
                    const SizedBox(width: 6),
                    Text(
                      activity.type.label,
                      style: TextStyle(
                        color: Colors.deepPurple.shade400,
                        fontSize: 12,
                      ),
                    ),
                    const Spacer(),
                    Icon(Icons.calendar_today,
                        size: 16, color: Colors.blueGrey.shade400),
                    const SizedBox(width: 6),
                    Text(
                      DateFormat("d MMMM y, HH:mm", "th")
                          .format(activity.dateTime),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                // สถานที่
                Row(
                  children: [
                    const Icon(Icons.location_on,
                        size: 16, color: Colors.redAccent),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        activity.location,
                        style: const TextStyle(fontSize: 12),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
