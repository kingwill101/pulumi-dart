// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_network_psc_config.dart';

class const InstanceNetwork({
  /// The network connect mode of the Filestore instance.
  /// If not provided, the connect mode defaults to
  /// DIRECT_PEERING.
  /// Default value is `DIRECT_PEERING`.
  /// Possible values are: `DIRECT_PEERING`, `PRIVATE_SERVICE_ACCESS`, `PRIVATE_SERVICE_CONNECT`.
  final pulumi.Input<String?>? connectMode,

  /// (Output)
  /// A list of IPv4 or IPv6 addresses.
  final pulumi.Input<List<String>?>? ipAddresses,

  /// IP versions for which the instance has
  /// IP addresses assigned.
  /// Each value may be one of: `ADDRESS_MODE_UNSPECIFIED`, `MODE_IPV4`, `MODE_IPV6`.
  required final pulumi.Input<List<String>> modes,

  /// The name of the GCE VPC network to which the
  /// instance is connected.
  required final pulumi.Input<String> network,

  /// Private Service Connect configuration.
  /// Should only be set when connectMode is PRIVATE_SERVICE_CONNECT.
  /// Structure is documented below.
  final pulumi.Input<InstanceNetworkPscConfig?>? pscConfig,

  /// A /29 CIDR block that identifies the range of IP
  /// addresses reserved for this instance.
  final pulumi.Input<String?>? reservedIpRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectMode': ?connectMode,
      'ipAddresses': ?ipAddresses,
      'modes': modes,
      'network': network,
      'pscConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceNetworkPscConfig,
            Map<String, dynamic>
          >(pscConfig, (value) => value.toMap()),
      'reservedIpRange': ?reservedIpRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectMode: pulumi.decodeOptionalInput(
        map['connectMode'],
        pulumi.decodeString,
      ),
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      modes: pulumi.decodeInput(
        map['modes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      pscConfig: pulumi.decodeOptionalObjectInput(
        map['pscConfig'],
        InstanceNetworkPscConfig.fromMap,
      ),
      reservedIpRange: pulumi.decodeOptionalInput(
        map['reservedIpRange'],
        pulumi.decodeString,
      ),
    );
  }
}
