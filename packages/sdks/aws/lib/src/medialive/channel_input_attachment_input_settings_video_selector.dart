// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelInputAttachmentInputSettingsVideoSelector({
  /// Color space of the input.
  final pulumi.Input<String?>? colorSpace,

  /// How MediaLive applies the color space metadata from the input.
  final pulumi.Input<String?>? colorSpaceUsage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'colorSpace': ?colorSpace,
      'colorSpaceUsage': ?colorSpaceUsage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      colorSpace: pulumi.decodeOptionalInput(
        map['colorSpace'],
        pulumi.decodeString,
      ),
      colorSpaceUsage: pulumi.decodeOptionalInput(
        map['colorSpaceUsage'],
        pulumi.decodeString,
      ),
    );
  }
}
