// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ds_record_algorithm_domains_v1alpha2.dart';
import 'ds_record_digest_type_domains_v1alpha2.dart';

/// Defines a Delegation Signer (DS) record, which is needed to enable DNSSEC for a domain. It contains a digest (hash) of a DNSKEY record that must be present in the domain's DNS zone.
class const DsRecordDomainsV1alpha2({
  /// The algorithm used to generate the referenced DNSKEY.
  final pulumi.Input<DsRecordAlgorithmDomainsV1alpha2?>? algorithm,

  /// The digest generated from the referenced DNSKEY.
  final pulumi.Input<String?>? digest,

  /// The hash function used to generate the digest of the referenced DNSKEY.
  final pulumi.Input<DsRecordDigestTypeDomainsV1alpha2?>? digestType,

  /// The key tag of the record. Must be set in range 0 -- 65535.
  final pulumi.Input<int?>? keyTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm':
          ?pulumi.Input.mapOptionalInputValue<
            DsRecordAlgorithmDomainsV1alpha2,
            String
          >(algorithm, (value) => value.wireValue),
      'digest': ?digest,
      'digestType':
          ?pulumi.Input.mapOptionalInputValue<
            DsRecordDigestTypeDomainsV1alpha2,
            String
          >(digestType, (value) => value.wireValue),
      'keyTag': ?keyTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeEnumOptionalInput(
        map['algorithm'],
        DsRecordAlgorithmDomainsV1alpha2.fromValue,
      ),
      digest: pulumi.decodeOptionalInput(map['digest'], pulumi.decodeString),
      digestType: pulumi.decodeEnumOptionalInput(
        map['digestType'],
        DsRecordDigestTypeDomainsV1alpha2.fromValue,
      ),
      keyTag: pulumi.decodeOptionalInput(map['keyTag'], pulumi.decodeInt),
    );
  }
}
