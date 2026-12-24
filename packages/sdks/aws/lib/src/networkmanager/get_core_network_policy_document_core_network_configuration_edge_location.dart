// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCoreNetworkPolicyDocumentCoreNetworkConfigurationEdgeLocation({
  /// ASN of the Core Network Edge in an AWS Region. By default, the ASN will be a single integer automatically assigned from `asnRanges`
  final pulumi.Input<String?>? asn,

  /// Local CIDR blocks for this Core Network Edge for AWS Transit Gateway Connect attachments. By default, this CIDR block will be one or more optional IPv4 and IPv6 CIDR prefixes auto-assigned from `insideCidrBlocks`.
  final pulumi.Input<List<String>?>? insideCidrBlocks,

  /// AWS Region code, such as `us-east-1`.
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': ?asn,
      'insideCidrBlocks': ?insideCidrBlocks,
      'location': location,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeOptionalInput(map['asn'], pulumi.decodeString),
      insideCidrBlocks: pulumi.decodeOptionalInput(
        map['insideCidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
