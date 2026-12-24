// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_device_posture_integration_config.dart';

/// Result data returned by getZeroTrustDevicePostureIntegration.
class const GetZeroTrustDevicePostureIntegrationResult({
  final String? accountId,

  /// The configuration object containing third-party integration information.
  final GetZeroTrustDevicePostureIntegrationConfig? config,

  /// API UUID.
  final String? id,

  /// API UUID.
  final String? integrationId,

  /// The interval between each posture check with the third-party API. Use `m` for minutes (e.g. `5m`) and `h` for hours (e.g. `12h`).
  final String? interval,

  /// The name of the device posture integration.
  final String? name,

  /// The type of device posture integration.
  /// Available values: "workspace*one", "crowdstrike*s2s", "uptycs", "intune", "kolide", "tanium*s2s", "sentinelone*s2s", "customS2s".
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'config': ?config?.toMap(),
      'id': ?id,
      'integrationId': ?integrationId,
      'interval': ?interval,
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      config: pulumi.decodeNullableObject(
        map['config'],
        GetZeroTrustDevicePostureIntegrationConfig.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      integrationId: pulumi.decodeOptional(
        map['integrationId'],
        pulumi.decodeString,
      ),
      interval: pulumi.decodeOptional(map['interval'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
