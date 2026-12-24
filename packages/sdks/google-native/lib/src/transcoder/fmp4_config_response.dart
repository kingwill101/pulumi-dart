// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// `fmp4` container configuration.
class const Fmp4ConfigResponse({
  /// Optional. Specify the codec tag string that will be used in the media bitstream. When not specified, the codec appropriate value is used. Supported H265 codec tags: - `hvc1` (default) - `hev1`
  required final pulumi.Input<String> codecTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'codecTag': codecTag};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codecTag: pulumi.decodeInput(map['codecTag'], pulumi.decodeString),
    );
  }
}
