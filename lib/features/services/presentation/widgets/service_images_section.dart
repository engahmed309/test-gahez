import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/utils/constants.dart';
import '../../../auth/sign_up/presentation/manager/sign_up_ui/sign_up_ui_cubit.dart';

class ServiceImagesSection extends StatelessWidget {
  const ServiceImagesSection({super.key, this.maxCount = 10});

  final int maxCount;

  Future<void> _chooseSource(BuildContext context) async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      showDragHandle: true,
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            _PickTile(
              icon: Icons.photo_camera_outlined,
              label: "الكاميرا",
              source: ImageSource.camera,
            ),
            _PickTile(
              icon: Icons.photo_library_outlined,
              label: "المعرض (متعدد)",
              source: ImageSource.gallery,
            ),
          ],
        ),
      ),
    );
    if (source == null) return;

    final cubit = context.read<SignUpUiCubit>();
    if (source == ImageSource.camera) {
      await cubit.addServiceImageFromCamera();
    } else {
      await cubit.addServiceImagesFromGallery(maxCount: maxCount);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpUiCubit, SignUpUiState>(
      buildWhen: (p, n) =>
          p.serviceImages != n.serviceImages || p.picking != n.picking,
      builder: (context, state) {
        final imgs = state.serviceImages;
        final canAdd = imgs.length < maxCount;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 96,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsetsDirectional.only(end: 12),
                itemCount: imgs.length + (canAdd ? 1 : 0),
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  // كارت إضافة
                  if (canAdd && index == imgs.length) {
                    return _AddImageCard(onTap: () => _chooseSource(context));
                  }

                  // صورة
                  final file = File(imgs[index].path);
                  return _ThumbImage(
                    file: file,
                    onRemove: () => context
                        .read<SignUpUiCubit>()
                        .removeServiceImageAt(index),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            // ==== Divider خفيف أسفل السكشن ====
            Container(
              height: 6,
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(3),
              ),
            ),

            if (state.picking) ...[
              const SizedBox(height: 10),
              const Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: kPrimaryColor,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _AddImageCard extends StatelessWidget {
  const _AddImageCard({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 96,
        height: 96,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black12),
        ),
        child: const Center(
          child: Icon(
            Icons.add_photo_alternate_outlined,
            size: 28,
            color: Colors.black54,
          ),
        ),
      ),
    );
  }
}

class _ThumbImage extends StatelessWidget {
  const _ThumbImage({required this.file, required this.onRemove});
  final File file;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.file(file, width: 96, height: 96, fit: BoxFit.cover),
        ),
        // زر × صغير أعلى اليمين
        Positioned(
          top: -6,
          right: -6,
          child: Material(
            color: Colors.white,
            shape: const CircleBorder(),
            elevation: 2,
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onRemove,
              child: const SizedBox(
                width: 24,
                height: 24,
                child: Center(child: Icon(Icons.close, size: 16)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PickTile extends StatelessWidget {
  const _PickTile({
    required this.icon,
    required this.label,
    required this.source,
  });
  final IconData icon;
  final String label;
  final ImageSource source;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      onTap: () => Navigator.pop(context, source),
    );
  }
}
