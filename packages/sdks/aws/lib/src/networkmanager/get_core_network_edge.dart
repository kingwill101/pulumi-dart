// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCoreNetworkEdge({
  /// ASN of the core network edge.
  required final pulumi.Input<int> asn,

  /// AWS region where the edge is located.
  required final pulumi.Input<String> edgeLocation,

  /// Inside IP addresses used for core network edges.
  required final pulumi.Input<List<String>> insideCidrBlocks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': asn,
      'edgeLocation': edgeLocation,
      'insideCidrBlocks': insideCidrBlocks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeInput(map['asn'], pulumi.decodeInt),
      edgeLocation: pulumi.decodeInput(
        map['edgeLocation'],
        pulumi.decodeString,
      ),
      insideCidrBlocks: pulumi.decodeInput(
        map['insideCidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
