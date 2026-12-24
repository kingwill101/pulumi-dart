// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceSourceEthernetRoute({
  /// Specifies the route destination address.
  final pulumi.Input<String?>? address,

  /// Defines the address family for the routing configuration.
  final pulumi.Input<String?>? family,

  /// Sets the gateway address for the route.
  required final pulumi.Input<String> gateway,

  /// Configures the routing metric for determining the best route.
  final pulumi.Input<double?>? metric,

  /// Specifies the netmask for the route configuration.
  final pulumi.Input<String?>? netmask,

  /// Sets the prefix length for the route configuration.
  final pulumi.Input<double?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'family': ?family,
      'gateway': gateway,
      'metric': ?metric,
      'netmask': ?netmask,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      gateway: pulumi.decodeInput(map['gateway'], pulumi.decodeString),
      metric: pulumi.decodeOptionalInput(map['metric'], pulumi.decodeNumber),
      netmask: pulumi.decodeOptionalInput(map['netmask'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeNumber),
    );
  }
}
