import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // For Haptic Feedback

class ProgressTracker extends StatefulWidget {
  final int completedFields;
  final int totalFields;

  const ProgressTracker({
    super.key,
    required this.completedFields,
    required this.totalFields,
  });

  @override
  State<ProgressTracker> createState() => _ProgressTrackerState();
}

class _ProgressTrackerState extends State<ProgressTracker>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  double _currentProgress = 0.0;
  String _message = "";

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _animation =
        Tween<double>(begin: 0, end: 0).animate(_controller);
    _updateProgress(0); // Initialize
  }

  @override
  void didUpdateWidget(ProgressTracker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.completedFields != oldWidget.completedFields) {
      _updateProgress(widget.completedFields / widget.totalFields);
    }
  }

  void _updateProgress(double newProgress) {
    String newMessage = "";
    if (newProgress == 1.0) {
      newMessage = "Ready for adventure! 🚀"; // [cite: 59]
      // Bonus: Haptic feedback
      HapticFeedback.lightImpact(); // 
    } else if (newProgress >= 0.75) {
      newMessage = "Almost done! 🏁"; // [cite: 58]
      if (_currentProgress < 0.75) HapticFeedback.lightImpact(); // 
    } else if (newProgress >= 0.5) {
      newMessage = "Halfway there! 🗺️"; // [cite: 57]
      if (_currentProgress < 0.5) HapticFeedback.lightImpact(); // 
    } else if (newProgress >= 0.25) {
      newMessage = "Great start! ✨"; // [cite: 56]
      if (_currentProgress < 0.25) HapticFeedback.lightImpact(); // 
    } else {
      newMessage = "Let's get started...";
    }

    _animation = Tween<double>(
      begin: _currentProgress,
      end: newProgress,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _controller.forward(from: 0);
    setState(() {
      _currentProgress = newProgress;
      _message = newMessage;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _message,
                      style: TextStyle(
                        color: Colors.deepPurple[800],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${(_animation.value * 100).toInt()}%',
                      style: TextStyle(
                        color: Colors.deepPurple[800],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: _animation.value,
                    minHeight: 12,
                    backgroundColor: Colors.deepPurple[100],
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(Colors.deepPurple),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}