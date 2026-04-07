import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/utils/constants.dart';
import '../../../../core/utils/network/api/network_api.dart';
import '../../../auth/sign_up/presentation/manager/sign_up_ui/sign_up_ui_cubit.dart';
import '../../../home/domain/entity/current_user_entity.dart';

class ProfileImageWidget extends StatelessWidget {
  const ProfileImageWidget({super.key});
  Future<void> _chooseAndPick(BuildContext context) async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      showDragHandle: true,
      builder: (_) {
        return SafeArea(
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
                label: "المعرض",
                source: ImageSource.gallery,
              ),
            ],
          ),
        );
      },
    );
    if (source == null) return;

    await context.read<SignUpUiCubit>().pickImage(ImageSlot.profile, source);
  }

  @override
  Widget build(BuildContext context) {
    CurrentUserEntity? currentUserEntity = Hive.box<CurrentUserEntity>(
      kCurrentUserBox,
    ).get(kCurrentUserBox);

    return Center(
      child: BlocBuilder<SignUpUiCubit, SignUpUiState>(
        buildWhen: (p, n) =>
            p.files[ImageSlot.profile]?.path !=
                n.files[ImageSlot.profile]?.path ||
            p.picking != n.picking,
        builder: (context, state) {
          final file = context.read<SignUpUiCubit>().fileOf(ImageSlot.profile);

          return Stack(
            alignment: Alignment.bottomRight,
            children: [
              CircleAvatar(
                radius: 55,
                backgroundColor: Colors.grey.shade200,
                backgroundImage: file != null
                    ? FileImage(File(file.path))
                    : NetworkImage(
                        "${Api.baseImageUrl}${currentUserEntity?.avatarUrl}",
                      ),
                // child: file == null
                //     ? Image.network(
                //         "${Api.baseImageUrl}${currentUserEntity?.avatarUrl}",
                //       )
                //     : null,
              ),
              Positioned(
                bottom: 0,
                right: 4,
                child: InkWell(
                  onTap: () => _chooseAndPick(context),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(
                      Icons.edit,
                      size: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              if (state.picking)
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: kPrimaryColor,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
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
