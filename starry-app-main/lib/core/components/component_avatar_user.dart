import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starry_app/app/config/constant/assets.dart';

enum AvatarType { defaultAvatar, network, cached, loading }

class ComponentAvatarUser extends StatelessWidget {
  const ComponentAvatarUser({
    super.key,
    this.type = AvatarType.defaultAvatar,
    this.imageUrl,
    this.bytes,
    this.size = 48,
  });

  final AvatarType type;
  final String? imageUrl;
  final Uint8List? bytes;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: SizedBox(width: size, height: size, child: _buildAvatar()),
    );
  }

  Widget _buildAvatar() {
    switch (type) {
      case AvatarType.loading:
        return _buildLoadingAvatar();

      case AvatarType.cached:
        if (bytes == null) return _defaultAvatar();
        return _buildMemoryAvatar();

      case AvatarType.network:
        if (imageUrl == null || imageUrl!.isEmpty) {
          return _defaultAvatar();
        }
        return _buildNetworkAvatar();

      case AvatarType.defaultAvatar:
        return _defaultAvatar();
    }
  }

  Widget _buildMemoryAvatar() {
    return Image.memory(
      bytes!,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => _defaultAvatar(),
    );
  }

  Widget _buildNetworkAvatar() {
    return Image.network(
      imageUrl!,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _defaultAvatar(),
    );
  }

  Widget _buildLoadingAvatar() {
    return Skeletonizer(
      enabled: true,
      child: Container(color: Colors.grey.shade300),
    );
  }

  Widget _defaultAvatar() {
    return Image.asset(AssetsImage.avatarBoy1, fit: BoxFit.cover);
  }
}


