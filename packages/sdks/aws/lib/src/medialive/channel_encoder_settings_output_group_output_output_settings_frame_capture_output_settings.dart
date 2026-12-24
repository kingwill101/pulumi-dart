// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsOutputGroupOutputOutputSettingsFrameCaptureOutputSettings({
  /// String concatenated to the end of the destination filename.
  final pulumi.Input<String?>? nameModifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nameModifier': ?nameModifier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nameModifier: pulumi.decodeOptionalInput(
        map['nameModifier'],
        pulumi.decodeString,
      ),
    );
  }
}
