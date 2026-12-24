// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_container.dart';
import 'get_network_ipam_config.dart';

/// Result data returned by getNetwork.
class const GetNetworkResult({
  /// Containers attached to the network.
  final List<GetNetworkContainer>? containers,

  /// The driver of the Docker network. Possible values are `bridge`, `host`, `overlay`, `macvlan`. See [network docs](https://docs.docker.com/network/#network-drivers) for more details.
  final String? driver,

  /// The ID of this resource.
  final String? id,

  /// If `true`, the network is internal.
  final bool? internal,

  /// The IPAM configuration options
  final List<GetNetworkIpamConfig>? ipamConfigs,

  /// The name of the Docker network.
  final String? name,

  /// Only available with bridge networks. See [bridge options docs](https://docs.docker.com/engine/reference/commandline/network_create/#bridge-driver-options) for more details.
  final Map<String, String>? options,

  /// Scope of the network. One of `swarm`, `global`, or `local`.
  final String? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containers': ?switch (containers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetNetworkContainer, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'driver': ?driver,
      'id': ?id,
      'internal': ?internal,
      'ipamConfigs': ?switch (ipamConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetNetworkIpamConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'options': ?options,
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containers: pulumi.decodeOptional(
        map['containers'],
        (value) => pulumi.decodeObjectList(value, GetNetworkContainer.fromMap),
      ),
      driver: pulumi.decodeOptional(map['driver'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      internal: pulumi.decodeOptional(map['internal'], pulumi.decodeBool),
      ipamConfigs: pulumi.decodeOptional(
        map['ipamConfigs'],
        (value) => pulumi.decodeObjectList(value, GetNetworkIpamConfig.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      options: pulumi.decodeOptional(
        map['options'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
    );
  }
}
