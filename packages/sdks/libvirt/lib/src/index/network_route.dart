// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkRoute({
  /// Sets the address for the static route in the network configuration.
  final pulumi.Input<String?>? address,

  /// Defines the address family (IPv4 or IPv6) to be used for the static route.
  final pulumi.Input<String?>? family,

  /// Specifies the gateway address to use for the static route.
  final pulumi.Input<String?>? gateway,

  /// Sets the metric value for the static route, influencing route selection.
  final pulumi.Input<String?>? metric,

  /// Configures the netmask for the static route address.
  final pulumi.Input<String?>? netmask,

  /// Defines the prefix length for the static route, particularly for IPv6 addresses.
  final pulumi.Input<double?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'family': ?family,
      'gateway': ?gateway,
      'metric': ?metric,
      'netmask': ?netmask,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      gateway: pulumi.decodeOptionalInput(map['gateway'], pulumi.decodeString),
      metric: pulumi.decodeOptionalInput(map['metric'], pulumi.decodeString),
      netmask: pulumi.decodeOptionalInput(map['netmask'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeNumber),
    );
  }
}
