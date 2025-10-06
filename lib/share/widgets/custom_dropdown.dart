import 'package:flutter/material.dart';

import '../colors.dart';

class CustomDropdown extends StatefulWidget {
  final List<String> items;
  final String selectedItem;
  final void Function(String?)? onChanged;
  final String title;
  const CustomDropdown({
    super.key,
    required this.items,
    required this.selectedItem,
    required this.onChanged,
    required this.title,
  });

  @override
  CustomDropdownState createState() => CustomDropdownState();
}

class CustomDropdownState extends State<CustomDropdown> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.title, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 8.0),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.0),
            color: const Color(0xFF262626),
          ),
          child: DropdownButtonHideUnderline(
            child: ButtonTheme(
              alignedDropdown: true,
              child: DropdownButton(
                style: const TextStyle(
                  fontSize: 17.0,
                  fontWeight: FontWeight.normal,
                  color: Colors.white,
                ),
                borderRadius: BorderRadius.circular(5.0),
                isExpanded: true,
                //value: EnumService.toStringValue((widget.selectedItem)),
                onChanged: widget.onChanged,
                dropdownColor: AppColors.black26,
                padding: const EdgeInsets.symmetric(
                  horizontal: 4.0,
                ),
                items: widget.items.map((String item) {
                  return DropdownMenuItem(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),
                icon: const Icon(Icons.arrow_drop_down),
                iconEnabledColor: AppColors.white,
                underline: const SizedBox(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
