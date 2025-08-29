import 'package:cloud_kitchen_app/widgets/textfeild.dart';
import 'package:flutter/material.dart';

class TimePickerWidget extends StatelessWidget {
  final String lable;
  final String? hint;
  final bool? isRequired;
  final Function(TimeOfDay?)? onTimeSelected;
  const TimePickerWidget({
    super.key,
    required this.lable,
    this.isRequired,
    this.hint,
    this.onTimeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return CustomFeild(
      label: lable,
      hint: hint ?? 'Select time',
      hintColor: hint != null ? Colors.black : null,
      onTap: () => showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              timePickerTheme: const TimePickerThemeData(
                backgroundColor: Colors.white,
              ),
            ),
            child: child!,
          );
        },
      ).then(
        (value) {
          if (value != null) {
            onTimeSelected?.call(value);
          }
        },
      ),
      readOnly: true,
      isRequired: isRequired,
      suffixIcon: Icon(
        Icons.access_time,
        color: Color(0xFFA4A7AE),
      ),
    );
  }
}
