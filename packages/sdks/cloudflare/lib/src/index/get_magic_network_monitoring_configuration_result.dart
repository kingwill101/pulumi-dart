// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_network_monitoring_configuration_warp_device.dart';

/// Result data returned by getMagicNetworkMonitoringConfiguration.
class const GetMagicNetworkMonitoringConfigurationResult({
  final String? accountId,

  /// Fallback sampling rate of flow messages being sent in packets per second. This should match the packet sampling rate configured on the router.
  final double? defaultSampling,

  /// The account name.
  final String? name,
  final List<String>? routerIps,
  final List<GetMagicNetworkMonitoringConfigurationWarpDevice>? warpDevices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'defaultSampling': ?defaultSampling,
      'name': ?name,
      'routerIps': ?routerIps,
      'warpDevices': ?switch (warpDevices) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMagicNetworkMonitoringConfigurationWarpDevice,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      defaultSampling: pulumi.decodeOptional(
        map['defaultSampling'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      routerIps: pulumi.decodeOptional(
        map['routerIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      warpDevices: pulumi.decodeOptional(
        map['warpDevices'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMagicNetworkMonitoringConfigurationWarpDevice.fromMap,
        ),
      ),
    );
  }
}
