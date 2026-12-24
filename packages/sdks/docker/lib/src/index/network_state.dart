// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_ipam_config.dart';
import 'network_label.dart';

/// Input properties used for looking up and filtering Network resources.
class const NetworkState({
  /// Enable manual container attachment to the network.
  final pulumi.Input<bool?>? attachable,

  /// The driver of the Docker network. Possible values are `bridge`, `host`, `overlay`, `macvlan`. See [network docs](https://docs.docker.com/network/#network-drivers) for more details.
  final pulumi.Input<String?>? driver,

  /// Create swarm routing-mesh network. Defaults to `false`.
  final pulumi.Input<bool?>? ingress,

  /// Whether the network is internal.
  final pulumi.Input<bool?>? internal,

  /// The IPAM configuration options
  final pulumi.Input<List<NetworkIpamConfig>?>? ipamConfigs,

  /// Driver used by the custom IP scheme of the network. Defaults to `default`
  final pulumi.Input<String?>? ipamDriver,

  /// Provide explicit options to the IPAM driver. Valid options vary with `ipamDriver` and refer to that driver's documentation for more details.
  final pulumi.Input<Map<String, String>?>? ipamOptions,

  /// Enable IPv6 networking. Defaults to `false`.
  final pulumi.Input<bool?>? ipv6,

  /// User-defined key/value metadata
  final pulumi.Input<List<NetworkLabel>?>? labels,

  /// The name of the Docker network.
  final pulumi.Input<String?>? name,

  /// Only available with bridge networks. See [bridge options docs](https://docs.docker.com/engine/reference/commandline/network_create/#bridge-driver-options) for more details.
  final pulumi.Input<Map<String, String>?>? options,

  /// Scope of the network. One of `swarm`, `global`, or `local`.
  final pulumi.Input<String?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachable': ?attachable,
      'driver': ?driver,
      'ingress': ?ingress,
      'internal': ?internal,
      'ipamConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkIpamConfig>,
            List<Map<String, dynamic>>
          >(
            ipamConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkIpamConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipamDriver': ?ipamDriver,
      'ipamOptions': ?ipamOptions,
      'ipv6': ?ipv6,
      'labels':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkLabel>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<NetworkLabel, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': ?name,
      'options': ?options,
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachable: pulumi.decodeOptionalInput(
        map['attachable'],
        pulumi.decodeBool,
      ),
      driver: pulumi.decodeOptionalInput(map['driver'], pulumi.decodeString),
      ingress: pulumi.decodeOptionalInput(map['ingress'], pulumi.decodeBool),
      internal: pulumi.decodeOptionalInput(map['internal'], pulumi.decodeBool),
      ipamConfigs: pulumi.decodeOptionalInput(
        map['ipamConfigs'],
        (value) => pulumi.decodeObjectList(value, NetworkIpamConfig.fromMap),
      ),
      ipamDriver: pulumi.decodeOptionalInput(
        map['ipamDriver'],
        pulumi.decodeString,
      ),
      ipamOptions: pulumi.decodeOptionalInput(
        map['ipamOptions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ipv6: pulumi.decodeOptionalInput(map['ipv6'], pulumi.decodeBool),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeObjectList(value, NetworkLabel.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      options: pulumi.decodeOptionalInput(
        map['options'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
    );
  }
}
