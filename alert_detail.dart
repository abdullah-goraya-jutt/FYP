import 'package:flutter/material.dart';

class AlertDetailPage extends StatelessWidget {
  final Map<String, dynamic> alert;

  const AlertDetailPage({super.key, required this.alert});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.blue[800],
        title: Text(
          alert['title'] ?? 'Alert Details',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Alert Image/Thumbnail
            Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: alert['hasThumbnail'] == true
                    ? const Icon(Icons.camera_alt, size: 80, color: Colors.grey)
                    : const Icon(Icons.security, size: 80, color: Colors.grey),
              ),
            ),

            const SizedBox(height: 24),

            // Alert Title
            Text(
              alert['title'] ?? 'Unknown Alert',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // Priority Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: _getPriorityColor(alert['priority']),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                alert['priority'] ?? 'Unknown',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Details Section
            _buildDetailRow('Location', alert['subtitle'] ?? 'Unknown'),
            _buildDetailRow('Time', alert['time'] ?? 'Unknown'),
            _buildDetailRow('Date', alert['date'] ?? 'Unknown'),

            const SizedBox(height: 32),

            // Description
            const Text(
              'Description',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _getDescription(alert['title']),
                style: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 15,
                  height: 1.5,
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Viewing camera footage...')),
                      );
                    },
                    icon: const Icon(Icons.videocam),
                    label: const Text('View Footage'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[700],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Alert dismissed')),
                      );
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.check),
                    label: const Text('Dismiss'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[800],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.grey[500],
              fontSize: 16,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Color _getPriorityColor(String? priority) {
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

  String _getDescription(String? title) {
    switch (title) {
      case 'Intrusion Alert':
        return 'An intrusion was detected in the monitored area. The system automatically captured footage and triggered an alert. Please review the footage and take necessary action.';
      case 'Motion Detected':
        return 'Motion was detected in the camera view. This could be a person, animal, or moving object. Review the footage to verify the source of motion.';
      case 'System Armed':
        return 'The security system was armed. All sensors are now active and monitoring for any unauthorized access.';
      case 'System Disarmed':
        return 'The security system was disarmed. Sensors are now in standby mode.';
      case 'Camera Offline':
        return 'The camera went offline. This could be due to network issues, power problems, or hardware failure. Please check the camera status.';
      default:
        return 'Alert details are being retrieved. Please check the camera footage for more information.';
    }
  }
}
