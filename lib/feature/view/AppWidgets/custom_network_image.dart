// ignore_for_file: must_be_immutable, prefer_typing_uninitialized_variables

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../util/managers/assets_manager.dart';

class CustomNetworkImage extends StatelessWidget {
  CustomNetworkImage({
    super.key,
    required this.imageUrl,
  });

  var imageUrl;

  @override
  Widget build(BuildContext context) {
    return (imageUrl == null || imageUrl == '' || imageUrl == false)
        ? Image.asset(
      AppMedia.default_user_image,
      fit: BoxFit.cover,)
        : CachedNetworkImage(
      imageUrl: imageUrl,
      fit: BoxFit.cover,
      // httpHeaders: ConstanceNetwork.header(TypeToken.Authorization),
      placeholder: (context, url) {
        return SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Image.asset(AppMedia.loading_shimmer, fit: BoxFit.cover),
        );
      },
      errorWidget: (context, url, error) {
        return Image.asset(
            AppMedia.default_user_image,
            fit: BoxFit.cover);
      },
    );
  }
}
