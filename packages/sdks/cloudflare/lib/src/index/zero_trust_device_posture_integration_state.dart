// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_device_posture_integration_config.dart';

/// Input properties used for looking up and filtering ZeroTrustDevicePostureIntegration resources.
class const ZeroTrustDevicePostureIntegrationState({
  final pulumi.Input<String?>? accountId,

  /// The configuration object containing third-party integration information.
  final pulumi.Input<ZeroTrustDevicePostureIntegrationConfig?>? config,

  /// The interval between each posture check with the third-party API. Use `m` for minutes (e.g. `5m`) and `h` for hours (e.g. `12h`).
  final pulumi.Input<String?>? interval,

  /// The name of the device posture integration.
  final pulumi.Input<String?>? name,

  /// The type of device posture integration.
  /// Available values: "workspace*one", "crowdstrike*s2s", "uptycs", "intune", "kolide", "tanium*s2s", "sentinelone*s2s", "customS2s".
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDevicePostureIntegrationConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'interval': ?interval,
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        ZeroTrustDevicePostureIntegrationConfig.fromMap,
      ),
      interval: pulumi.decodeOptionalInput(
        map['interval'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
