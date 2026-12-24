// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamInput({
  /// The video height in pixels. A value of `-1` means the height is unknown. The value becomes available after the upload and before the video is ready.
  final pulumi.Input<int?>? height,

  /// The video width in pixels. A value of `-1` means the width is unknown. The value becomes available after the upload and before the video is ready.
  final pulumi.Input<int?>? width,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'height': ?height, 'width': ?width};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      height: pulumi.decodeOptionalInput(map['height'], pulumi.decodeInt),
      width: pulumi.decodeOptionalInput(map['width'], pulumi.decodeInt),
    );
  }
}
