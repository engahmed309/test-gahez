// services_drop_down.dart
import 'package:flutter/material.dart';
import 'package:gahez_egypt/core/utils/helper.dart';

import '../../../../core/utils/constants.dart';

class ServiceDropDown extends StatelessWidget {
  const ServiceDropDown({
    super.key,
    this.items, // اختياري للباكورد كومبات
    this.entries, // ← الجديد: نمرّر Entries فيها id/label
    required this.value,
    required this.onSelected,
    this.errorText,
    this.label,
  });

  final List<String>? items; // لو عايز تستمر بصيغة قديمة (أسماء فقط)
  final List<DropdownMenuEntry<String>>? entries; // ← نستخدمها لو متاحة
  final String? value; // ← هنا نخزن الid
  final ValueChanged<String?> onSelected;
  final String? errorText;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final fieldWidth = constraints.maxWidth;

        // لو entries موجودة نستخدمها؛ وإلا نبني من items كنصوص فقط
        final effectiveEntries =
            entries ??
            (items ?? const <String>[])
                .map((e) => DropdownMenuEntry<String>(value: e, label: e))
                .toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: kPrimaryColor.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: DropdownMenu<String>(
                width: fieldWidth,
                initialSelection: value, // ← id المختار
                onSelected: onSelected,
                alignmentOffset: const Offset(-10, 0),
                menuStyle: MenuStyle(
                  alignment: AlignmentDirectional.bottomStart,
                  backgroundColor: const WidgetStatePropertyAll(Colors.white),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  maximumSize: WidgetStatePropertyAll(Size(fieldWidth, 320)),
                  elevation: const WidgetStatePropertyAll(4),
                ),
                trailingIcon: const Icon(Icons.keyboard_arrow_down),
                inputDecorationTheme: const InputDecorationTheme(
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
                textStyle: const TextStyle(fontSize: 14),

                // 👇 هنا نعرض الاسم ونخزن الid
                dropdownMenuEntries: effectiveEntries,

                label: Text(
                  label ??
                      (context.locale.translate('select_service') ??
                          'اختر الخدمة'),
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                hintText:
                    context.locale.translate('select_service') ?? 'اختر الخدمة',
              ),
            ),
            if (errorText != null) ...[
              const SizedBox(height: 6),
              Text(
                errorText!,
                style: const TextStyle(color: Colors.red, fontSize: 12),
              ),
            ],
          ],
        );
      },
    );
  }
}
