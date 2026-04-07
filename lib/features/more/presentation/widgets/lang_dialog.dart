import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart'; // context.locale.translate / isEn
import 'package:gahez_egypt/features/splash/presentation/manger/locale_cubit/locale_cubit.dart';

class LanguageSelectorDialog extends StatelessWidget {
  const LanguageSelectorDialog({super.key});

  /// استدعِها لفتح الديالوج
  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => const LanguageSelectorDialog(),
    );
  }

  String _tr(BuildContext context, String key, String fallback) =>
      context.locale.translate(key) ?? fallback;

  @override
  Widget build(BuildContext context) {
    bool isEnglish = context.locale.isEnLocale; // اللغة الحالية

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: StatefulBuilder(
        builder: (ctx, setState) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // العنوان + أيقونة
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      context.locale.translate('item_language')!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.language, size: 18, color: Colors.black),
                  ],
                ),
                const SizedBox(height: 16),

                // العربية
                _LangRadioTile(
                  label: context.locale.translate('language_ar') ?? 'العربية',
                  selected: !isEnglish,
                  onTap: () => setState(() => isEnglish = false),
                ),

                // الإنجليزية
                _LangRadioTile(
                  label: context.locale.translate('language_en') ?? 'English',
                  selected: isEnglish,
                  onTap: () => setState(() => isEnglish = true),
                ),

                const SizedBox(height: 16),
                SizedBox(
                  height: 44,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kPrimaryColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      final cubit = context.read<LocaleCubit>();
                      // ما نغيرش غير لو اختلفت عن الحالية
                      if (isEnglish != context.locale.isEnLocale) {
                        isEnglish ? cubit.toEnglish() : cubit.toArabic();
                      }
                      Navigator.of(ctx).pop();
                    },
                    child: Text(
                      context.locale.translate('confirm')!,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// عنصر صف للغة مع راديو على اليمين
class _LangRadioTile extends StatelessWidget {
  const _LangRadioTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
            Radio<bool>(
              value: true,
              groupValue: selected,
              onChanged: (_) => onTap(),
              activeColor: kPrimaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
