import 'package:flutter/material.dart';
import 'package:flutter_application_1/View/alert_detail.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  int selectedTabIndex = 0;
  final List<String> tabs = ['All', 'Motion', 'Intrusion', 'System'];

  final List<Map<String, dynamic>> historyEvents = [
    {
      'title': 'Intrusion Alert',
      'subtitle': 'Front Door Camera',
      'time': '2:45 PM',
      'date': 'Today',
      'priority': 'Critical',
      'dotColor': Colors.red,
      'hasThumbnail': true,
    },
    {
      'title': 'Motion Detected',
      'subtitle': 'Backyard Camera',
      'time': '1:30 PM',
      'date': 'Today',
      'priority': 'Medium',
      'dotColor': Colors.orange,
      'hasThumbnail': true,
    },
    {
      'title': 'System Armed',
      'subtitle': 'Security System',
      'time': '12:00 PM',
      'date': 'Today',
      'priority': 'Info',
      'dotColor': Colors.blue,
      'hasThumbnail': false,
    },
    {
      'title': 'Motion Detected',
      'subtitle': 'Garage Camera',
      'time': '10:15 AM',
      'date': 'Today',
      'priority': 'Medium',
      'dotColor': Colors.orange,
      'hasThumbnail': true,
    },
    {
      'title': 'Camera Offline',
      'subtitle': 'Side Entrance Camera',
      'time': '9:30 AM',
      'date': 'Today',
      'priority': 'Warning',
      'dotColor': Colors.grey,
      'hasThumbnail': false,
    },
    {
      'title': 'Intrusion Alert',
      'subtitle': 'Living Room Camera',
      'time': '8:45 AM',
      'date': 'Today',
      'priority': 'Critical',
      'dotColor': Colors.red,
      'hasThumbnail': true,
    },
    {
      'title': 'System Disarmed',
      'subtitle': 'Security System',
      'time': '7:00 AM',
      'date': 'Today',
      'priority': 'Info',
      'dotColor': Colors.blue,
      'hasThumbnail': false,
    },
    {
      'title': 'Motion Detected',
      'subtitle': 'Front Door Camera',
      'time': '11:45 PM',
      'date': 'Yesterday',
      'priority': 'Medium',
      'dotColor': Colors.orange,
      'hasThumbnail': true,
    },
  ];

  void _showEventDetail(Map<String, dynamic> event) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AlertDetailPage(alert: event),
      ),
    );
  }

  List<Map<String, dynamic>> get _filteredEvents {
    if (selectedTabIndex == 0) return historyEvents; // All
    
    String filterType = tabs[selectedTabIndex];
    return historyEvents.where((event) {
      String title = event['title'].toString().toLowerCase();
      switch (filterType) {
        case 'Motion':
          return title.contains('motion');
        case 'Intrusion':
          return title.contains('intrusion');
        case 'System':
          return title.contains('system') || title.contains('armed') || title.contains('disarmed') || title.contains('offline');
        default:
          return true;
      }
    }).toList();
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'Critical':
        return Colors.red;
      case 'Medium':
        return Colors.orange;
      case 'Info':
        return Colors.blue;
      case 'Warning':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.blue[800],
        title: const Text(
          'History',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Filter Tabs
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: tabs.length,
              itemBuilder: (context, index) {
                bool isSelected = selectedTabIndex == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedTabIndex = index;
                    });
                    // Future mein filter logic add kar sakte hain
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.blue : Colors.grey[800],
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      tabs[index],
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.grey[400],
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Events List
          Expanded(
            child: _filteredEvents.isEmpty
              ? Center(
                  child: Text(
                    'No ${tabs[selectedTabIndex]} events found',
                    style: TextStyle(color: Colors.grey[500], fontSize: 16),
                  ),
                )
              : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filteredEvents.length,
              itemBuilder: (context, index) {
                final event = _filteredEvents[index];
                return GestureDetector(
                  onTap: () => _showEventDetail(event),
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        // Left Dot + Thumbnail
                        Stack(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: Colors.grey[800],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: event['hasThumbnail']
                                  ? const Icon(Icons.camera_alt, color: Colors.white70, size: 32)
                                  : const Icon(Icons.security, color: Colors.white70, size: 32),
                            ),
                            Positioned(
                              top: -4,
                              left: -4,
                              child: Container(
                                width: 16,
                                height: 16,
                                decoration: BoxDecoration(
                                  color: event['dotColor'],
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.black, width: 3),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(width: 16),

                        // Title, Subtitle, Time
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                event['title'],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                event['subtitle'],
                                style: TextStyle(color: Colors.grey[400], fontSize: 15),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '🕒 ${event['time']} • ${event['date']}',
                                style: TextStyle(color: Colors.grey[500], fontSize: 14),
                              ),
                            ],
                          ),
                        ),

                        // Priority Badge
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: _getPriorityColor(event['priority']),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            event['priority'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}