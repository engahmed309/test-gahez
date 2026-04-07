import 'package:flutter/material.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';

class CustomDatePicker extends StatelessWidget {
  const CustomDatePicker({
    super.key,
    required this.value,
    required this.onChanged,
    this.validator,
  });

  final DateTime? value;
  final ValueChanged<DateTime?> onChanged;
  final String? Function(DateTime?)? validator;

  @override
  Widget build(BuildContext context) {
    return FormField<DateTime?>(
      initialValue: value, // مهم لو فيه قيمة مبدئية
      validator: validator,
      builder: (field) {
        // اعتمد على قيمة الـ FormField أولاً، ولو null استخدم اللي جاية من الأب
        final effectiveValue = field.value ?? value;

        Future<void> pickDate() async {
          FocusScope.of(context).unfocus();
          final picked = await showDatePicker(
            context: context,
            initialDate: effectiveValue ?? DateTime.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime(2100),
            builder: (context, child) {
              return Theme(
                data: Theme.of(context).copyWith(
                  colorScheme: ColorScheme.light(primary: kPrimaryColor),
                ),
                child: child!,
              );
            },
          );
          if (picked != null) {
            // حدّث الـ FormField + الأب
            field.didChange(picked);
            onChanged(picked);
          }
        }

        // controller للعرض فقط
        final controller = TextEditingController(
          text: effectiveValue == null
              ? ''
              : "${effectiveValue.day}/${effectiveValue.month}/${effectiveValue.year}",
        );

        final hasError = field.hasError;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              readOnly: true,
              controller: controller,
              onTap: pickDate, // مفيش didChange(value) تاني
              decoration: InputDecoration(
                hintText:
                    context.locale.translate("select_date") ?? "حدد التاريخ",
                hintStyle: const TextStyle(color: Colors.black54, fontSize: 16),
                suffixIcon: const Icon(
                  Icons.calendar_month,
                  color: Colors.black54,
                ),
                filled: true,
                fillColor: Colors.white,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: hasError
                        ? Colors.red
                        : kPrimaryColor.withOpacity(.35),
                    width: 1.5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: hasError
                        ? Colors.red
                        : kPrimaryColor.withOpacity(.35),
                    width: 2,
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
              ),
            ),
            if (hasError) ...[
              const SizedBox(height: 6),
              Text(
                field.errorText ?? '',
                style: const TextStyle(color: Colors.red, fontSize: 12),
              ),
            ],
          ],
        );
      },
    );
  }
}
