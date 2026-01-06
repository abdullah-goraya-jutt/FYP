import 'package:flutter/material.dart';

class CameraSettingsPage extends StatefulWidget {
  const CameraSettingsPage({
    super.key,
    required this.cameraName,
    this.onNameChanged,
    this.focusNameField = false,
  });

  final String cameraName;
  final ValueChanged<String>? onNameChanged;
  final bool focusNameField;

  @override
  State<CameraSettingsPage> createState() => _CameraSettingsPageState();
}

class _CameraSettingsPageState extends State<CameraSettingsPage> {
  double _motionSensitivity = 75.0; // 75%
  bool _nightVision = true;
  bool _notifications = true;
  bool _audioRecording = true;
  bool _autoRotate = false;
  late final TextEditingController _nameController;
  final FocusNode _nameFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.cameraName);
    if (widget.focusNameField) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _nameFocus.requestFocus());
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nameFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.white),
          onPressed: () => Navigator.pop(context), // Properly working back button
        ),
        title: const Text(
          'Camera Settings',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: (value) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(value)),
              );
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'Reset settings', child: Text('Reset settings')),
              PopupMenuItem(value: 'Share camera', child: Text('Share camera')),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Camera Name
                    _buildCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Camera Name',
                            style: TextStyle(color: Colors.white70, fontSize: 15),
                          ),
                          const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.grey[800],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: TextField(
                                controller: _nameController,
                                focusNode: _nameFocus,
                                style: const TextStyle(color: Colors.white, fontSize: 18),
                                decoration: const InputDecoration(
                                  hintText: 'Camera name',
                                  hintStyle: TextStyle(color: Colors.white54),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Resolution
                    _buildCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Resolution',
                            style: TextStyle(color: Colors.white70, fontSize: 15),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                            decoration: BoxDecoration(
                              color: Colors.grey[800],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: const [
                                Text(
                                  '1080p Full HD',
                                  style: TextStyle(color: Colors.white, fontSize: 18),
                                ),
                                Icon(Icons.keyboard_arrow_down, color: Colors.white54),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Motion Sensitivity
                    _buildCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Motion Sensitivity',
                                style: TextStyle(color: Colors.white70, fontSize: 15),
                              ),
                              Text(
                                '${_motionSensitivity.toInt()}%',
                                style: const TextStyle(
                                  color: Colors.blue,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              thumbColor: Colors.blue,
                              activeTrackColor: Colors.blue[300],
                              inactiveTrackColor: Colors.grey[700],
                              trackHeight: 6,
                              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
                              overlayShape: const RoundSliderOverlayShape(overlayRadius: 24),
                            ),
                            child: Slider(
                              value: _motionSensitivity,
                              min: 0,
                              max: 100,
                              onChanged: (value) {
                                setState(() {
                                  _motionSensitivity = value;
                                });
                              },
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Low', style: TextStyle(color: Colors.grey, fontSize: 13)),
                                Text('Medium', style: TextStyle(color: Colors.grey, fontSize: 13)),
                                Text('High', style: TextStyle(color: Colors.grey, fontSize: 13)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Night Vision
                    _buildToggleCard(
                      icon: Icons.nightlight_round,
                      title: 'Night Vision',
                      subtitle: 'Enhanced low-light recording',
                      value: _nightVision,
                      onChanged: (val) => setState(() => _nightVision = val),
                    ),

                    const SizedBox(height: 12),

                    // Notifications
                    _buildToggleCard(
                      icon: Icons.notifications_active,
                      title: 'Notifications',
                      subtitle: 'Alert me when motion detected',
                      value: _notifications,
                      onChanged: (val) => setState(() => _notifications = val),
                    ),

                    const SizedBox(height: 12),

                    // Audio Recording
                    _buildToggleCard(
                      icon: Icons.mic,
                      title: 'Audio Recording',
                      subtitle: 'Record audio with video',
                      value: _audioRecording,
                      onChanged: (val) => setState(() => _audioRecording = val),
                    ),

                    const SizedBox(height: 12),

                    // Auto-Rotate
                    _buildToggleCard(
                      icon: Icons.screen_rotation,
                      title: 'Auto-Rotate',
                      subtitle: 'Adjust orientation automatically',
                      value: _autoRotate,
                      onChanged: (val) => setState(() => _autoRotate = val),
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),

            // Save Changes Button
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () {
                  final trimmedName = _nameController.text.trim();
                  if (trimmedName.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please enter a camera name')),
                    );
                    return;
                  }

                  widget.onNameChanged?.call(trimmedName);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Settings saved successfully!'),
                      backgroundColor: Colors.green,
                    ),
                  );
                  Navigator.pop(context, trimmedName);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[700],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 8,
                ),
                child: const Text(
                  'SAVE CHANGES',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable Card
  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2D),
        borderRadius: BorderRadius.circular(20),
      ),
      child: child,
    );
  }

  // Toggle Card with Icon
  Widget _buildToggleCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2D),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue[700]!.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.blue[400], size: 26),
          ),
          const SizedBox(width: 16),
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
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white60, fontSize: 14),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: Colors.white,
            activeTrackColor: Colors.blue[600],
            inactiveTrackColor: Colors.grey[600],
            thumbColor: WidgetStateProperty.all(Colors.white),
          ),
        ],
      ),
    );
  }
}