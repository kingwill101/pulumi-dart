// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsVideoDescriptionCodecSettingsH264SettingsFilterSettingsTemporalFilterSettings({
  /// Post filter sharpening.
  final pulumi.Input<String?>? postFilterSharpening,

  /// Filter strength.
  final pulumi.Input<String?>? strength,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postFilterSharpening': ?postFilterSharpening,
      'strength': ?strength,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postFilterSharpening: pulumi.decodeOptionalInput(
        map['postFilterSharpening'],
        pulumi.decodeString,
      ),
      strength: pulumi.decodeOptionalInput(
        map['strength'],
        pulumi.decodeString,
      ),
    );
  }
}
