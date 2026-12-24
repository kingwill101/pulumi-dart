// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsMotionGraphicsConfigurationMotionGraphicsSettings({
  /// HTML motion graphics settings. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>? htmlMotionGraphicsSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'htmlMotionGraphicsSettings': ?htmlMotionGraphicsSettings,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      htmlMotionGraphicsSettings: pulumi.decodeOptionalInput(
        map['htmlMotionGraphicsSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
