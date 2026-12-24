// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a Delegation Signer (DS) record, which is needed to enable DNSSEC for a domain. It contains a digest (hash) of a DNSKEY record that must be present in the domain's DNS zone.
class const DsRecordResponseDomainsV1alpha2({
  /// The algorithm used to generate the referenced DNSKEY.
  required final pulumi.Input<String> algorithm,

  /// The digest generated from the referenced DNSKEY.
  required final pulumi.Input<String> digest,

  /// The hash function used to generate the digest of the referenced DNSKEY.
  required final pulumi.Input<String> digestType,

  /// The key tag of the record. Must be set in range 0 -- 65535.
  required final pulumi.Input<int> keyTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': algorithm,
      'digest': digest,
      'digestType': digestType,
      'keyTag': keyTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], pulumi.decodeString),
      digest: pulumi.decodeInput(map['digest'], pulumi.decodeString),
      digestType: pulumi.decodeInput(map['digestType'], pulumi.decodeString),
      keyTag: pulumi.decodeInput(map['keyTag'], pulumi.decodeInt),
    );
  }
}
