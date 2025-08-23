// ignore_for_file: constant_identifier_names
enum ImageType {
  Gif('.gif'),
  Png('.png');

  final String type;
  const ImageType(this.type);

  @override String toString() => type;
}