// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsVideoDescriptionCodecSettingsH265SettingsColorSpaceSettingsHdr10Settings({
  /// Sets the MaxCLL value for HDR10.
  final pulumi.Input<int?>? maxCll,

  /// Sets the MaxFALL value for HDR10.
  final pulumi.Input<int?>? maxFall,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxCll': ?maxCll, 'maxFall': ?maxFall};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxCll: pulumi.decodeOptionalInput(map['maxCll'], pulumi.decodeInt),
      maxFall: pulumi.decodeOptionalInput(map['maxFall'], pulumi.decodeInt),
    );
  }
}
