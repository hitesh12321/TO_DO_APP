import 'package:flutter/material.dart';

class Showd {
  static showDialogBox(
    BuildContext context,
    VoidCallback onpressedCreate,
    TextEditingController _controller,
  ) {
    return showDialog(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        actions: [
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,

                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('CANCEL'),
                  ),
                  ElevatedButton(
                    onPressed: onpressedCreate,
                    child: Text('CREATE'),
                  ),
                ],
              ),
            ],
          ),
        ],

        title: TextField(
          controller: _controller,
          decoration: InputDecoration(
            hintText: "Enter Task",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
      ),
    );
  }
}
