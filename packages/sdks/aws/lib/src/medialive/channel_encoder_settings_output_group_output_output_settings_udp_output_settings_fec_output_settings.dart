// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsOutputGroupOutputOutputSettingsUdpOutputSettingsFecOutputSettings({
  /// Height of the FEC protection matrix.
  final pulumi.Input<int?>? columnDepth,

  /// Enables column only or column and row based FEC.
  final pulumi.Input<String?>? includeFec,

  /// Width of the FEC protection matrix.
  final pulumi.Input<int?>? rowLength,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnDepth': ?columnDepth,
      'includeFec': ?includeFec,
      'rowLength': ?rowLength,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnDepth: pulumi.decodeOptionalInput(
        map['columnDepth'],
        pulumi.decodeInt,
      ),
      includeFec: pulumi.decodeOptionalInput(
        map['includeFec'],
        pulumi.decodeString,
      ),
      rowLength: pulumi.decodeOptionalInput(map['rowLength'], pulumi.decodeInt),
    );
  }
}
