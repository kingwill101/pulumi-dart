// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CoreNetworkEdge({
  /// ASN of a core network edge.
  final pulumi.Input<int?>? asn,

  /// Region where a core network edge is located.
  final pulumi.Input<String?>? edgeLocation,

  /// Inside IP addresses used for core network edges.
  final pulumi.Input<List<String>?>? insideCidrBlocks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': ?asn,
      'edgeLocation': ?edgeLocation,
      'insideCidrBlocks': ?insideCidrBlocks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeOptionalInput(map['asn'], pulumi.decodeInt),
      edgeLocation: pulumi.decodeOptionalInput(
        map['edgeLocation'],
        pulumi.decodeString,
      ),
      insideCidrBlocks: pulumi.decodeOptionalInput(
        map['insideCidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
