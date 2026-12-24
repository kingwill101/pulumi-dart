// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRouteTableRoute({
  /// The destination CIDR to which the route applies.
  required final pulumi.Input<String> addressPrefix,

  /// The name of the Route Table.
  required final pulumi.Input<String> name,

  /// Contains the IP address packets should be forwarded to.
  required final pulumi.Input<String> nextHopInIpAddress,

  /// The type of Azure hop the packet should be sent to.
  required final pulumi.Input<String> nextHopType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': addressPrefix,
      'name': name,
      'nextHopInIpAddress': nextHopInIpAddress,
      'nextHopType': nextHopType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nextHopInIpAddress: pulumi.decodeInput(
        map['nextHopInIpAddress'],
        pulumi.decodeString,
      ),
      nextHopType: pulumi.decodeInput(map['nextHopType'], pulumi.decodeString),
    );
  }
}
