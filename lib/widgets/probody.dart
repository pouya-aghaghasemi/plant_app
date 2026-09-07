import 'package:flutter/material.dart';

class BodyProfile extends StatelessWidget {
  final String texti;
  final IconData iconi;
  const BodyProfile({super.key, required this.texti, required this.iconi});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.arrow_back_ios,
          size: 20,
          color: const Color.fromARGB(255, 109, 109, 109),
        ),
        Spacer(),
        Text(
          texti,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: const Color.fromARGB(255, 109, 109, 109),
          ),
        ),
        SizedBox(width: 10),

        Icon(iconi, color: const Color.fromARGB(255, 109, 109, 109)),
      ],
    );
  }
}
