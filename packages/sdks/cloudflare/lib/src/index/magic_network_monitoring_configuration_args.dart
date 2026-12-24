// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'magic_network_monitoring_configuration_warp_device.dart';

/// {@template pulumi_index_magic_network_monitoring_configuration_magic_network_monitoring_configuration_args_doc}
/// The set of arguments for MagicNetworkMonitoringConfiguration.
/// {@endtemplate}
/// {@macro pulumi_index_magic_network_monitoring_configuration_magic_network_monitoring_configuration_args_doc}
class const MagicNetworkMonitoringConfigurationArgs({
  required final pulumi.Input<String> accountId,

  /// Fallback sampling rate of flow messages being sent in packets per second. This should match the packet sampling rate configured on the router.
  final pulumi.Input<double?>? defaultSampling,

  /// The account name.
  required final pulumi.Input<String> name,
  final pulumi.Input<List<String>?>? routerIps,
  final pulumi.Input<List<MagicNetworkMonitoringConfigurationWarpDevice>?>?
  warpDevices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'defaultSampling': ?defaultSampling,
      'name': name,
      'routerIps': ?routerIps,
      'warpDevices':
          ?pulumi.Input.mapOptionalInputValue<
            List<MagicNetworkMonitoringConfigurationWarpDevice>,
            List<Map<String, dynamic>>
          >(
            warpDevices,
            (value) =>
                pulumi.Input.encodeList<
                  MagicNetworkMonitoringConfigurationWarpDevice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      defaultSampling: pulumi.decodeOptionalInput(
        map['defaultSampling'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      routerIps: pulumi.decodeOptionalInput(
        map['routerIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      warpDevices: pulumi.decodeOptionalInput(
        map['warpDevices'],
        (value) => pulumi.decodeObjectList(
          value,
          MagicNetworkMonitoringConfigurationWarpDevice.fromMap,
        ),
      ),
    );
  }
}
