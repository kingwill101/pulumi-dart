// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStreamWatermarksResult({
  /// The date and a time a watermark profile was created.
  required final pulumi.Input<String> created,

  /// The source URL for a downloaded image. If the watermark profile was created via direct upload, this field is null.
  required final pulumi.Input<String> downloadedFrom,

  /// The height of the image in pixels.
  required final pulumi.Input<int> height,

  /// A short description of the watermark profile.
  required final pulumi.Input<String> name,

  /// The translucency of the image. A value of `0.0` makes the image completely transparent, and `1.0` makes the image completely opaque. Note that if the image is already semi-transparent, setting this to `1.0` will not make the image completely opaque.
  required final pulumi.Input<double> opacity,

  /// The whitespace between the adjacent edges (determined by position) of the video and the image. `0.0` indicates no padding, and `1.0` indicates a fully padded video width or length, as determined by the algorithm.
  required final pulumi.Input<double> padding,

  /// The location of the image. Valid positions are: `upperRight`, `upperLeft`, `lowerLeft`, `lowerRight`, and `center`. Note that `center` ignores the `padding` parameter.
  required final pulumi.Input<String> position,

  /// The size of the image relative to the overall size of the video. This parameter will adapt to horizontal and vertical videos automatically. `0.0` indicates no scaling (use the size of the image as-is), and `1.0`fills the entire video.
  required final pulumi.Input<double> scale,

  /// The size of the image in bytes.
  required final pulumi.Input<double> size,

  /// The unique identifier for a watermark profile.
  required final pulumi.Input<String> uid,

  /// The width of the image in pixels.
  required final pulumi.Input<int> width,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': created,
      'downloadedFrom': downloadedFrom,
      'height': height,
      'name': name,
      'opacity': opacity,
      'padding': padding,
      'position': position,
      'scale': scale,
      'size': size,
      'uid': uid,
      'width': width,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      downloadedFrom: pulumi.decodeInput(
        map['downloadedFrom'],
        pulumi.decodeString,
      ),
      height: pulumi.decodeInput(map['height'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      opacity: pulumi.decodeInput(map['opacity'], pulumi.decodeNumber),
      padding: pulumi.decodeInput(map['padding'], pulumi.decodeNumber),
      position: pulumi.decodeInput(map['position'], pulumi.decodeString),
      scale: pulumi.decodeInput(map['scale'], pulumi.decodeNumber),
      size: pulumi.decodeInput(map['size'], pulumi.decodeNumber),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
      width: pulumi.decodeInput(map['width'], pulumi.decodeInt),
    );
  }
}
