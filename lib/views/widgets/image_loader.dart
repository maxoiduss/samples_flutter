import 'package:flutter/material.dart';
import '/views/widgets/widgets.dart';
import 'enums/image_type.dart';

abstract class ImageLoader extends AssetImage {
  const ImageLoader(String assetName, ImageType type, { super.bundle, super.package}) : super('$assetName$type');
}

class GifLoader2 extends ImageLoader {
  const GifLoader2(String assetName, {super.bundle, super.package}) : super(assetName, ImageType.Gif);
}

class GifLoader extends Image {
  GifLoader({required String name,
    super.key,
    super.bundle,
    super.frameBuilder,
    super.errorBuilder,
    super.scale,
    double? width,
    double? height,
    super.color,
    super.opacity})
  : super.asset('${Folders.gifs}$name${ImageType.Gif}',
                width: width ?? standartSize.width,
                height: height ?? standartSize.height);

  
  static const Size standartSize = Size(96, 96);
}