// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_device_posture_integration_config.dart';

/// {@template pulumi_index_zero_trust_device_posture_integration_zero_trust_device_posture_integration_args_doc}
/// The set of arguments for ZeroTrustDevicePostureIntegration.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_device_posture_integration_zero_trust_device_posture_integration_args_doc}
class const ZeroTrustDevicePostureIntegrationArgs({
  required final pulumi.Input<String> accountId,

  /// The configuration object containing third-party integration information.
  required final pulumi.Input<ZeroTrustDevicePostureIntegrationConfig> config,

  /// The interval between each posture check with the third-party API. Use `m` for minutes (e.g. `5m`) and `h` for hours (e.g. `12h`).
  required final pulumi.Input<String> interval,

  /// The name of the device posture integration.
  required final pulumi.Input<String> name,

  /// The type of device posture integration.
  /// Available values: "workspace*one", "crowdstrike*s2s", "uptycs", "intune", "kolide", "tanium*s2s", "sentinelone*s2s", "customS2s".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'config':
          pulumi.Input.mapInputValue<
            ZeroTrustDevicePostureIntegrationConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'interval': interval,
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      config: pulumi.decodeObjectInput(
        map['config'],
        ZeroTrustDevicePostureIntegrationConfig.fromMap,
      ),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
