// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettingsM2tsSettingsDvbTdtSettings({
  /// Number of milliseconds between instances of this table in the output transport stream.
  final pulumi.Input<int?>? repInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'repInterval': ?repInterval};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      repInterval: pulumi.decodeOptionalInput(
        map['repInterval'],
        pulumi.decodeInt,
      ),
    );
  }
}
