import 'package:flutter/material.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  // Sample data - aap isse API se replace kar sakte hain
  final List<Map<String, dynamic>> alerts = const [
    {
      'title': 'Intrusion Alert',
      'timeAgo': '2 minutes ago',
      'exactTime': '2:45 PM',
      'color': Colors.red,
    },
    {
      'title': 'Motion Detected',
      'timeAgo': '15 minutes ago',
      'exactTime': '2:32 PM',
      'color': Colors.blue,
    },
    {
      'title': 'Door Opened',
      'timeAgo': '1 hour ago',
      'exactTime': '1:47 PM',
      'color': Colors.green,
    },
    {
      'title': 'Motion Detected',
      'timeAgo': '2 hours ago',
      'exactTime': '12:50 PM',
      'color': Colors.orange,
    },
    {
      'title': 'Window Opened',
      'timeAgo': '3 hours ago',
      'exactTime': '11:32 AM',
      'color': Colors.purple,
    },
    {
      'title': 'System Armed',
      'timeAgo': '5 hours ago',
      'exactTime': '9:15 AM',
      'color': Colors.teal,
    },
    {
      'title': 'Motion Detected',
      'timeAgo': 'Yesterday',
      'exactTime': '11:23 PM',
      'color': Colors.indigo,
    },
    {
      'title': 'Low Battery',
      'timeAgo': 'Yesterday',
      'exactTime': '6:45 PM',
      'color': Colors.amber,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.blue[800],
        title: const Text(
          'Alerts',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.filter_list),
          ),
        ],
      ),
      body: Column(
        children: [
          // Tab Bar Section
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[800],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Center(
                      child: Text(
                        'All Alerts',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      'Critical',
                      style: TextStyle(color: Colors.grey[500]),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Alerts List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: alerts.length,
              itemBuilder: (context, index) {
                final alert = alerts[index];
                return _buildAlertItem(
                  title: alert['title'],
                  timeAgo: alert['timeAgo'],
                  exactTime: alert['exactTime'],
                  borderColor: alert['color'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertItem({
    required String title,
    required String timeAgo,
    required String exactTime,
    required Color borderColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(16),
          border: Border(left: BorderSide(color: borderColor, width: 6)),
        ),
        child: Row(
          children: [
            // Camera Thumbnail
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.camera_alt,
                color: Colors.white70,
                size: 30,
              ),
            ),
            const SizedBox(width: 16),

            // Title and Time
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '$timeAgo • $exactTime',
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // Checkbox on right
            const Icon(
              Icons.check_box_outline_blank,
              color: Colors.white54,
              size: 28,
            ),
          ],
        ),
      ),
    );
  }
}