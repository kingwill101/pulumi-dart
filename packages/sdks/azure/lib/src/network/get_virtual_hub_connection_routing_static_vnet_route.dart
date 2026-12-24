// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualHubConnectionRoutingStaticVnetRoute({
  /// A list of CIDR Ranges which is used as Address Prefixes.
  required final pulumi.Input<List<String>> addressPrefixes,

  /// The name of the Connection which should be retrieved.
  required final pulumi.Input<String> name,

  /// The IP Address which is used for the Next Hop.
  required final pulumi.Input<String> nextHopIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixes': addressPrefixes,
      'name': name,
      'nextHopIpAddress': nextHopIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nextHopIpAddress: pulumi.decodeInput(
        map['nextHopIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
