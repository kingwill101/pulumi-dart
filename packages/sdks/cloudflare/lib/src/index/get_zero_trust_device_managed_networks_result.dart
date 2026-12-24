// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_device_managed_networks_config.dart';

/// Result data returned by getZeroTrustDeviceManagedNetworks.
class const GetZeroTrustDeviceManagedNetworksResult({
  final String? accountId,

  /// The configuration object containing information for the WARP client to detect the managed network.
  final GetZeroTrustDeviceManagedNetworksConfig? config,

  /// API UUID.
  final String? id,

  /// The name of the device managed network. This name must be unique.
  final String? name,

  /// API UUID.
  final String? networkId,

  /// The type of device managed network.
  /// Available values: "tls".
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'config': ?config?.toMap(),
      'id': ?id,
      'name': ?name,
      'networkId': ?networkId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      config: pulumi.decodeNullableObject(
        map['config'],
        GetZeroTrustDeviceManagedNetworksConfig.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkId: pulumi.decodeOptional(map['networkId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
