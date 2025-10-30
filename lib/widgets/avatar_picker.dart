import 'package:flutter/material.dart';

class AvatarPicker extends StatelessWidget {
  final List<String> avatars;
  final String selectedAvatar;
  final Function(String) onSelect;

  const AvatarPicker({
    super.key,
    required this.avatars,
    required this.selectedAvatar,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'Choose Your Avatar',
          style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: avatars.map((avatar) {
            bool isSelected = (avatar == selectedAvatar);
            return GestureDetector(
              onTap: () => onSelect(avatar),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color:
                      isSelected ? Colors.deepPurple[100] : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected
                        ? Colors.deepPurple
                        : Colors.grey.withOpacity(0.5),
                    width: 2,
                  ),
                ),
                child: Text(
                  avatar,
                  style: const TextStyle(fontSize: 40),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}