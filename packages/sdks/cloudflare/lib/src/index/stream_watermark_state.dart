// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering StreamWatermark resources.
class const StreamWatermarkState({
  /// The account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// The date and a time a watermark profile was created.
  final pulumi.Input<String?>? created,

  /// The source URL for a downloaded image. If the watermark profile was created via direct upload, this field is null.
  final pulumi.Input<String?>? downloadedFrom,

  /// The height of the image in pixels.
  final pulumi.Input<int?>? height,

  /// The unique identifier for a watermark profile.
  final pulumi.Input<String?>? identifier,

  /// A short description of the watermark profile.
  final pulumi.Input<String?>? name,

  /// The translucency of the image. A value of `0.0` makes the image completely transparent, and `1.0` makes the image completely opaque. Note that if the image is already semi-transparent, setting this to `1.0` will not make the image completely opaque.
  final pulumi.Input<double?>? opacity,

  /// The whitespace between the adjacent edges (determined by position) of the video and the image. `0.0` indicates no padding, and `1.0` indicates a fully padded video width or length, as determined by the algorithm.
  final pulumi.Input<double?>? padding,

  /// The location of the image. Valid positions are: `upperRight`, `upperLeft`, `lowerLeft`, `lowerRight`, and `center`. Note that `center` ignores the `padding` parameter.
  final pulumi.Input<String?>? position,

  /// The size of the image relative to the overall size of the video. This parameter will adapt to horizontal and vertical videos automatically. `0.0` indicates no scaling (use the size of the image as-is), and `1.0`fills the entire video.
  final pulumi.Input<double?>? scale,

  /// The size of the image in bytes.
  final pulumi.Input<double?>? size,

  /// The unique identifier for a watermark profile.
  final pulumi.Input<String?>? uid,

  /// URL of the watermark image to copy.
  final pulumi.Input<String?>? url,

  /// The width of the image in pixels.
  final pulumi.Input<int?>? width,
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
      'url': ?url,
      'width': ?width,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      downloadedFrom: pulumi.decodeOptionalInput(
        map['downloadedFrom'],
        pulumi.decodeString,
      ),
      height: pulumi.decodeOptionalInput(map['height'], pulumi.decodeInt),
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      opacity: pulumi.decodeOptionalInput(map['opacity'], pulumi.decodeNumber),
      padding: pulumi.decodeOptionalInput(map['padding'], pulumi.decodeNumber),
      position: pulumi.decodeOptionalInput(
        map['position'],
        pulumi.decodeString,
      ),
      scale: pulumi.decodeOptionalInput(map['scale'], pulumi.decodeNumber),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeNumber),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      width: pulumi.decodeOptionalInput(map['width'], pulumi.decodeInt),
    );
  }
}
