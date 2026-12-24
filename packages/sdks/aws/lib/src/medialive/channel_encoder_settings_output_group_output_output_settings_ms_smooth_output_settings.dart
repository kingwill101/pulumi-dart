// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsOutputGroupOutputOutputSettingsMsSmoothOutputSettings({
  /// Only applicable when this output is referencing an H.265 video description. Specifies whether MP4 segments should be packaged as HEV1 or HVC1.
  final pulumi.Input<String?>? h265PackagingType,

  /// String concatenated to the end of the destination filename.
  final pulumi.Input<String?>? nameModifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'h265PackagingType': ?h265PackagingType,
      'nameModifier': ?nameModifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      h265PackagingType: pulumi.decodeOptionalInput(
        map['h265PackagingType'],
        pulumi.decodeString,
      ),
      nameModifier: pulumi.decodeOptionalInput(
        map['nameModifier'],
        pulumi.decodeString,
      ),
    );
  }
}
