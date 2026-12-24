// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HciLogicalNetworkSubnetRoute({
  /// The Address in CIDR notation. Changing this forces a new resource to be created.
  required final pulumi.Input<String> addressPrefix,

  /// The name of the route. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The IPv4 address of the next hop. Changing this forces a new resource to be created.
  required final pulumi.Input<String> nextHopIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': addressPrefix,
      'name': ?name,
      'nextHopIpAddress': nextHopIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nextHopIpAddress: pulumi.decodeInput(
        map['nextHopIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
