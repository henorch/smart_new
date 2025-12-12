import 'package:flutter/material.dart';

class Textinput extends StatefulWidget {
  final String hinttext;
  final Widget fieldIcon;
  final bool obsstate;
  final TextEditingController fieldcontroller;

  const Textinput({
    super.key,
    required this.hinttext,
    required this.fieldIcon,
    required this.obsstate,
    required this.fieldcontroller,
  });

  @override
  State<Textinput> createState() => _TextinputState();
}

class _TextinputState extends State<Textinput> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: const Offset(0, 2),
          )
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: widget.fieldcontroller,
        obscureText: widget.obsstate,
        decoration: InputDecoration(
          hintText: widget.hinttext,
          border: InputBorder.none,
          icon: widget.fieldIcon,
        ),
      ),
    );
  }
}
