// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsVideoDescriptionCodecSettingsH265SettingsTimecodeBurninSettings({
  /// Prefix on the burned-in timecode.
  final pulumi.Input<String?>? prefix,

  /// Size of the burned-in timecode.
  final pulumi.Input<String?>? timecodeBurninFontSize,

  /// Position of the burned-in timecode.
  final pulumi.Input<String?>? timecodeBurninPosition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prefix': ?prefix,
      'timecodeBurninFontSize': ?timecodeBurninFontSize,
      'timecodeBurninPosition': ?timecodeBurninPosition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      timecodeBurninFontSize: pulumi.decodeOptionalInput(
        map['timecodeBurninFontSize'],
        pulumi.decodeString,
      ),
      timecodeBurninPosition: pulumi.decodeOptionalInput(
        map['timecodeBurninPosition'],
        pulumi.decodeString,
      ),
    );
  }
}
