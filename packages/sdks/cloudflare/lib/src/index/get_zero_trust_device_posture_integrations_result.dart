// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_device_posture_integrations_result_config.dart';

class const GetZeroTrustDevicePostureIntegrationsResult({
  /// The configuration object containing third-party integration information.
  required final pulumi.Input<GetZeroTrustDevicePostureIntegrationsResultConfig>
  config,

  /// API UUID.
  required final pulumi.Input<String> id,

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
      'config':
          pulumi.Input.mapInputValue<
            GetZeroTrustDevicePostureIntegrationsResultConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'id': id,
      'interval': interval,
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        GetZeroTrustDevicePostureIntegrationsResultConfig.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
