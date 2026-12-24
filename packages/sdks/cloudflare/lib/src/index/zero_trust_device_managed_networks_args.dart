// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_device_managed_networks_config.dart';

/// {@template pulumi_index_zero_trust_device_managed_networks_zero_trust_device_managed_networks_args_doc}
/// The set of arguments for ZeroTrustDeviceManagedNetworks.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_device_managed_networks_zero_trust_device_managed_networks_args_doc}
class const ZeroTrustDeviceManagedNetworksArgs({
  required final pulumi.Input<String> accountId,

  /// The configuration object containing information for the WARP client to detect the managed network.
  required final pulumi.Input<ZeroTrustDeviceManagedNetworksConfig> config,

  /// The name of the device managed network. This name must be unique.
  required final pulumi.Input<String> name,

  /// The type of device managed network.
  /// Available values: "tls".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'config':
          pulumi.Input.mapInputValue<
            ZeroTrustDeviceManagedNetworksConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      config: pulumi.decodeObjectInput(
        map['config'],
        ZeroTrustDeviceManagedNetworksConfig.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
