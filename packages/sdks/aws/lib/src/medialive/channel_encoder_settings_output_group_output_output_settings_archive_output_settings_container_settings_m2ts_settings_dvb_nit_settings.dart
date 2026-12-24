// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettingsM2tsSettingsDvbNitSettings({
  /// Numeric value placed in the Network Information Table.
  required final pulumi.Input<int> networkId,

  /// Network name text placed in the Network Information Table.
  required final pulumi.Input<String> networkName,

  /// Number of milliseconds between instances of this table in the output transport stream.
  final pulumi.Input<int?>? repInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkId': networkId,
      'networkName': networkName,
      'repInterval': ?repInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkId: pulumi.decodeInput(map['networkId'], pulumi.decodeInt),
      networkName: pulumi.decodeInput(map['networkName'], pulumi.decodeString),
      repInterval: pulumi.decodeOptionalInput(
        map['repInterval'],
        pulumi.decodeInt,
      ),
    );
  }
}
