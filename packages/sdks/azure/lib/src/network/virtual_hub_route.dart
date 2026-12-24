// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualHubRoute({
  /// A list of Address Prefixes.
  required final pulumi.Input<List<String>> addressPrefixes,

  /// The IP Address that Packets should be forwarded to as the Next Hop.
  required final pulumi.Input<String> nextHopIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixes': addressPrefixes,
      'nextHopIpAddress': nextHopIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nextHopIpAddress: pulumi.decodeInput(
        map['nextHopIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
