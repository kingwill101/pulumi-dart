// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getStreamWatermark.
class const GetStreamWatermarkResult({
  /// The account identifier tag.
  final String? accountId,

  /// The date and a time a watermark profile was created.
  final String? created,

  /// The source URL for a downloaded image. If the watermark profile was created via direct upload, this field is null.
  final String? downloadedFrom,

  /// The height of the image in pixels.
  final int? height,

  /// The unique identifier for a watermark profile.
  final String? identifier,

  /// A short description of the watermark profile.
  final String? name,

  /// The translucency of the image. A value of `0.0` makes the image completely transparent, and `1.0` makes the image completely opaque. Note that if the image is already semi-transparent, setting this to `1.0` will not make the image completely opaque.
  final double? opacity,

  /// The whitespace between the adjacent edges (determined by position) of the video and the image. `0.0` indicates no padding, and `1.0` indicates a fully padded video width or length, as determined by the algorithm.
  final double? padding,

  /// The location of the image. Valid positions are: `upperRight`, `upperLeft`, `lowerLeft`, `lowerRight`, and `center`. Note that `center` ignores the `padding` parameter.
  final String? position,

  /// The size of the image relative to the overall size of the video. This parameter will adapt to horizontal and vertical videos automatically. `0.0` indicates no scaling (use the size of the image as-is), and `1.0`fills the entire video.
  final double? scale,

  /// The size of the image in bytes.
  final double? size,

  /// The unique identifier for a watermark profile.
  final String? uid,

  /// The width of the image in pixels.
  final int? width,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'created': ?created,
      'downloadedFrom': ?downloadedFrom,
      'height': ?height,
      'identifier': ?identifier,
      'name': ?name,
      'opacity': ?opacity,
      'padding': ?padding,
      'position': ?position,
      'scale': ?scale,
      'size': ?size,
      'uid': ?uid,
      'width': ?width,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      downloadedFrom: pulumi.decodeOptional(
        map['downloadedFrom'],
        pulumi.decodeString,
      ),
      height: pulumi.decodeOptional(map['height'], pulumi.decodeInt),
      identifier: pulumi.decodeOptional(map['identifier'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      opacity: pulumi.decodeOptional(map['opacity'], pulumi.decodeNumber),
      padding: pulumi.decodeOptional(map['padding'], pulumi.decodeNumber),
      position: pulumi.decodeOptional(map['position'], pulumi.decodeString),
      scale: pulumi.decodeOptional(map['scale'], pulumi.decodeNumber),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeNumber),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      width: pulumi.decodeOptional(map['width'], pulumi.decodeInt),
    );
  }
}
