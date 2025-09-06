// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class customCheckBoxLIstTile extends StatelessWidget {
  final bool taskDone;

  final void Function(bool?)? onChanged;
  final String taskName;
  final TextEditingController controller;
  final void Function(BuildContext)? onPressedDelete;

  const customCheckBoxLIstTile({
    super.key,
    required this.taskDone,
    required this.onChanged,
    required this.taskName,
    required this.controller,
    required this.onPressedDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Slidable(
      endActionPane: ActionPane(
        motion: ScrollMotion(),

        children: [
          SlidableAction(
            label: "delete",
            onPressed: onPressedDelete,
            icon: Icons.delete_outline,
            backgroundColor: Colors.redAccent,
            borderRadius: BorderRadius.all(Radius.circular(10)),
            autoClose: true,
          ),
        ],
      ),
      child: Container(
        padding: EdgeInsets.all(12),

        child: CheckboxListTile(
          contentPadding: EdgeInsets.all(6),

          value: taskDone,
          onChanged: onChanged,
          title: Padding(
            padding: const EdgeInsets.all(10.0),
            child: //TextField(
                //   controller: controller,
                //   decoration: InputDecoration(hintText: "Enter Task"),
                // ),
                Text(
                  taskName,
                  style: TextStyle(
                    fontSize: 20,
                    decoration: taskDone ? TextDecoration.lineThrough : null,
                  ),
                ),
          ),
          tileColor: Theme.of(context).colorScheme.secondary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}
