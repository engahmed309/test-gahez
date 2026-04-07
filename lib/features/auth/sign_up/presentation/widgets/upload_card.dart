import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/constants.dart';
import '../manager/sign_up_ui/sign_up_ui_cubit.dart';

class UploadCard extends StatelessWidget {
  const UploadCard({
    super.key,
    required this.slot,
    required this.label,
    this.width,
    this.height = 100,
    this.radius = 12,
    required this.onTapPick,
    this.onRemove,
  });

  final ImageSlot slot;
  final String label;
  final double? width;
  final double height;
  final double radius;
  final VoidCallback onTapPick;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpUiCubit, SignUpUiState>(
      buildWhen: (p, n) =>
          p.files[slot]?.path != n.files[slot]?.path || p.picking != n.picking,
      builder: (context, state) {
        // ✅ هنا نستخدم الكيوبت بدل state.fileOf
        final file = context.read<SignUpUiCubit>().fileOf(slot);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //  Text(label, textDirection: Directionality.of(context)),
            //  const SizedBox(height: 6),
            InkWell(
              onTap: onTapPick,
              borderRadius: BorderRadius.circular(radius),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(radius),
                child: Container(
                  width: width ?? double.infinity,
                  height: height,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Theme.of(context).primaryColor.withOpacity(.35),
                    ),
                    color: Colors.white,
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (file != null)
                        Image.file(File(file.path), fit: BoxFit.cover)
                      else
                        const Center(
                          child: Icon(Icons.upload_rounded, size: 28),
                        ),
                      if (state.picking)
                        ColoredBox(
                          color: Colors.black.withOpacity(.08),
                          child: const Center(
                            child: SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: kPrimaryColor,
                              ),
                            ),
                          ),
                        ),
                      if (file != null)
                        Positioned(
                          top: 6,
                          left: 6,
                          child: IconButton(
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.white.withOpacity(.85),
                              padding: const EdgeInsets.all(6),
                            ),
                            icon: const Icon(Icons.close, size: 18),
                            onPressed: onRemove,
                            tooltip: 'إزالة الصورة',
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
