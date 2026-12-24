// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ds_record_algorithm.dart';
import 'ds_record_digest_type.dart';

/// Defines a Delegation Signer (DS) record, which is needed to enable DNSSEC for a domain. It contains a digest (hash) of a DNSKEY record that must be present in the domain's DNS zone.
class const DsRecord({
  /// The algorithm used to generate the referenced DNSKEY.
  final pulumi.Input<DsRecordAlgorithm?>? algorithm,

  /// The digest generated from the referenced DNSKEY.
  final pulumi.Input<String?>? digest,

  /// The hash function used to generate the digest of the referenced DNSKEY.
  final pulumi.Input<DsRecordDigestType?>? digestType,

  /// The key tag of the record. Must be set in range 0 -- 65535.
  final pulumi.Input<int?>? keyTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm':
          ?pulumi.Input.mapOptionalInputValue<DsRecordAlgorithm, String>(
            algorithm,
            (value) => value.wireValue,
          ),
      'digest': ?digest,
      'digestType':
          ?pulumi.Input.mapOptionalInputValue<DsRecordDigestType, String>(
            digestType,
            (value) => value.wireValue,
          ),
      'keyTag': ?keyTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeEnumOptionalInput(
        map['algorithm'],
        DsRecordAlgorithm.fromValue,
      ),
      digest: pulumi.decodeOptionalInput(map['digest'], pulumi.decodeString),
      digestType: pulumi.decodeEnumOptionalInput(
        map['digestType'],
        DsRecordDigestType.fromValue,
      ),
      keyTag: pulumi.decodeOptionalInput(map['keyTag'], pulumi.decodeInt),
    );
  }
}
