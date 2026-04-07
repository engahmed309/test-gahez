import 'package:flutter/material.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';

class UserProviderToggler extends StatelessWidget {
  const UserProviderToggler({
    super.key,
    required this.isCustomer,
    required this.onChanged,
  });

  final bool isCustomer;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F1F1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // عميل
          Expanded(
            child: GestureDetector(
              onTap: () => onChanged(true),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 35,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isCustomer ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: isCustomer
                      ? [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 8,
                            offset: const Offset(0, 5),
                            spreadRadius: 3,
                          ),
                        ]
                      : [],
                ),
                child: Text(
                  context.locale.translate("customer")!,
                  style: TextStyle(
                    color: kGreyTextColor,
                    fontWeight: isCustomer ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),

          // مقدم خدمة
          Expanded(
            child: GestureDetector(
              onTap: () => onChanged(false),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 35,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: !isCustomer ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: !isCustomer
                      ? [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 8,
                            offset: const Offset(0, 5),
                            spreadRadius: 3,
                          ),
                        ]
                      : [],
                ),
                child: Text(
                  context.locale.translate("service_provider")!,
                  style: TextStyle(
                    color: kGreyTextColor,
                    fontWeight: !isCustomer ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
