import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

abstract class _ImageAsset extends StatelessWidget {
  const _ImageAsset(
    this.assetName, {
    super.key,
    this.width,
    this.height,
    this.rotation,
    this.alignment = .center,
    this.boxWidth,
    this.boxHeight,
    this.boxAlignment = .center,
    this.padding,
    this.fit = .contain,
  });

  final String assetName;
  final double? width;
  final double? height;
  final double? rotation;
  final Alignment alignment;
  final double? boxWidth;
  final double? boxHeight;
  final Alignment boxAlignment;
  final EdgeInsets? padding;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    Widget asset = buildAsset(context);

    if (rotation != null) {
      asset = Transform.rotate(
        angle: rotation! * pi / 180.0,
        child: asset,
      );
    }

    if (padding != null) {
      asset = Padding(
        padding: padding!,
        child: asset,
      );
    }

    if ((boxWidth != null) || (boxHeight != null)) {
      asset = Container(
        width: boxWidth,
        height: boxHeight,
        alignment: boxAlignment,
        child: SizedBox(
          width: width,
          height: height,
          child: asset,
        ),
      );
    }

    return asset;
  }

  // Implement this method to return asset type (extension)
  String get type;

  // Implement this method to build specific type asset
  Widget buildAsset(BuildContext context);

  String get fullAssetName => 'assets/images/$type/$assetName.$type';
}

class SvgAsset extends _ImageAsset {
  const SvgAsset(
    super.assetName, {
    super.key,
    super.width,
    super.height,
    super.rotation,
    super.alignment,
    super.boxWidth,
    super.boxHeight,
    super.boxAlignment,
    super.padding,
    super.fit,
    this.color,
  });

  final Color? color;

  @override
  Widget buildAsset(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) =>
        SvgPicture.asset(
          fullAssetName,
          width: width ?? (constraints.hasTightWidth ? constraints.maxWidth : null),
          height: height ?? (constraints.hasTightHeight ?  constraints.maxHeight : null),
          fit: fit,
          alignment: alignment,
          colorFilter: color != null
            ? ColorFilter.mode(
                color!,
                .srcIn,
              )
            : null,
        ),
    );
  }

  @override
  String get type => 'svg';
}

class PngAsset extends _ImageAsset {
 const PngAsset(
    super.assetName, {
    super.key,
    super.width,
    super.height,
    super.rotation,
    super.alignment,
    super.boxWidth,
    super.boxHeight,
    super.boxAlignment,
    super.padding,
    super.fit,
  });

  @override
  Widget buildAsset(BuildContext context) {
    return Image.asset(
      fullAssetName,
      width: width,
      height: height,
      alignment: alignment,
      fit: fit,
    );
  }

  @override
  String get type => 'png';
}
