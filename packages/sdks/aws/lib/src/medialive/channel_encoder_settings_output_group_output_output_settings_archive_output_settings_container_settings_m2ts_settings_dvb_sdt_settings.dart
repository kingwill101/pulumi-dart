// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettingsM2tsSettingsDvbSdtSettings({
  /// Service Description Table output behavior.
  final pulumi.Input<String?>? outputSdt,

  /// Number of milliseconds between instances of this table in the output transport stream.
  final pulumi.Input<int?>? repInterval,

  /// Service name placed in the `serviceDescriptor` in the Service Description Table.
  final pulumi.Input<String?>? serviceName,

  /// Service provider name placed in the `serviceDescriptor` in the Service Description Table.
  final pulumi.Input<String?>? serviceProviderName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'outputSdt': ?outputSdt,
      'repInterval': ?repInterval,
      'serviceName': ?serviceName,
      'serviceProviderName': ?serviceProviderName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      outputSdt: pulumi.decodeOptionalInput(
        map['outputSdt'],
        pulumi.decodeString,
      ),
      repInterval: pulumi.decodeOptionalInput(
        map['repInterval'],
        pulumi.decodeInt,
      ),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      serviceProviderName: pulumi.decodeOptionalInput(
        map['serviceProviderName'],
        pulumi.decodeString,
      ),
    );
  }
}
