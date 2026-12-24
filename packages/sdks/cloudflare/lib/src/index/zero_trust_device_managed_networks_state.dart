// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_device_managed_networks_config.dart';

/// Input properties used for looking up and filtering ZeroTrustDeviceManagedNetworks resources.
class const ZeroTrustDeviceManagedNetworksState({
  final pulumi.Input<String?>? accountId,

  /// The configuration object containing information for the WARP client to detect the managed network.
  final pulumi.Input<ZeroTrustDeviceManagedNetworksConfig?>? config,

  /// The name of the device managed network. This name must be unique.
  final pulumi.Input<String?>? name,

  /// API UUID.
  final pulumi.Input<String?>? networkId,

  /// The type of device managed network.
  /// Available values: "tls".
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDeviceManagedNetworksConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'name': ?name,
      'networkId': ?networkId,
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
        ZeroTrustDeviceManagedNetworksConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkId: pulumi.decodeOptionalInput(
        map['networkId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
