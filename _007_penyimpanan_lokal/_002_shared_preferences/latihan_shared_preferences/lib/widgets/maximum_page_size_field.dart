import 'package:flutter/material.dart';
import 'package:latihan_shared_preferences/widgets/title_form.dart';
import 'package:latihan_shared_preferences/utils/page_size_number.dart';

class MaximumPageSizeField extends StatelessWidget {

  final TextEditingController controller;

  const MaximumPageSizeField({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TitleForm(
            'Maximum page size:',
          ),
          const SizedBox.square(dimension: 4),
          DropdownMenu(
            controller: controller,
            initialSelection: defaultPageSizeNumbers,
            dropdownMenuEntries: maximumPageSizeNumbers
                .map(
                  (pageSizeNumber) => DropdownMenuEntry(
                value: pageSizeNumber,
                label: pageSizeNumber.toString(),
              ),
            )
                .toList(),
          ),
        ],
      ),
    );
  }
}