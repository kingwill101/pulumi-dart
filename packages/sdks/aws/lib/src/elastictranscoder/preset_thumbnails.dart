// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PresetThumbnails({
  /// The aspect ratio of thumbnails. The following values are valid: auto, 1:1, 4:3, 3:2, 16:9
  final pulumi.Input<String?>? aspectRatio,

  /// The format of thumbnails, if any. Valid formats are jpg and png.
  final pulumi.Input<String?>? format,

  /// The approximate number of seconds between thumbnails. The value must be an integer. The actual interval can vary by several seconds from one thumbnail to the next.
  final pulumi.Input<String?>? interval,

  /// The maximum height of thumbnails, in pixels. If you specify auto, Elastic Transcoder uses 1080 (Full HD) as the default value. If you specify a numeric value, enter an even integer between 32 and 3072, inclusive.
  final pulumi.Input<String?>? maxHeight,

  /// The maximum width of thumbnails, in pixels. If you specify auto, Elastic Transcoder uses 1920 (Full HD) as the default value. If you specify a numeric value, enter an even integer between 32 and 4096, inclusive.
  final pulumi.Input<String?>? maxWidth,

  /// When you set PaddingPolicy to Pad, Elastic Transcoder might add black bars to the top and bottom and/or left and right sides of thumbnails to make the total size of the thumbnails match the values that you specified for thumbnail MaxWidth and MaxHeight settings.
  final pulumi.Input<String?>? paddingPolicy,

  /// The width and height of thumbnail files in pixels, in the format WidthxHeight, where both values are even integers. The values cannot exceed the width and height that you specified in the Video:Resolution object. (To better control resolution and aspect ratio of thumbnails, we recommend that you use the thumbnail values `maxWidth`, `maxHeight`, `sizingPolicy`, and `paddingPolicy` instead of `resolution` and `aspectRatio`. The two groups of settings are mutually exclusive. Do not use them together)
  final pulumi.Input<String?>? resolution,

  /// A value that controls scaling of thumbnails. Valid values are: `Fit`, `Fill`, `Stretch`, `Keep`, `ShrinkToFit`, and `ShrinkToFill`.
  final pulumi.Input<String?>? sizingPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aspectRatio': ?aspectRatio,
      'format': ?format,
      'interval': ?interval,
      'maxHeight': ?maxHeight,
      'maxWidth': ?maxWidth,
      'paddingPolicy': ?paddingPolicy,
      'resolution': ?resolution,
      'sizingPolicy': ?sizingPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aspectRatio: pulumi.decodeOptionalInput(
        map['aspectRatio'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      interval: pulumi.decodeOptionalInput(
        map['interval'],
        pulumi.decodeString,
      ),
      maxHeight: pulumi.decodeOptionalInput(
        map['maxHeight'],
        pulumi.decodeString,
      ),
      maxWidth: pulumi.decodeOptionalInput(
        map['maxWidth'],
        pulumi.decodeString,
      ),
      paddingPolicy: pulumi.decodeOptionalInput(
        map['paddingPolicy'],
        pulumi.decodeString,
      ),
      resolution: pulumi.decodeOptionalInput(
        map['resolution'],
        pulumi.decodeString,
      ),
      sizingPolicy: pulumi.decodeOptionalInput(
        map['sizingPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
