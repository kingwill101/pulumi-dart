// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The delegation signer information.
class const DelegationSignerInfoResponse({
  /// The digest algorithm type represents the standard digest algorithm number used to construct the digest. See: https://www.iana.org/assignments/ds-rr-types/ds-rr-types.xhtml
  required final pulumi.Input<int> digestAlgorithmType,

  /// The digest value is a cryptographic hash value of the referenced DNSKEY Resource Record.
  required final pulumi.Input<String> digestValue,

  /// The record represents a delegation signer (DS) record.
  required final pulumi.Input<String> record,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'digestAlgorithmType': digestAlgorithmType,
      'digestValue': digestValue,
      'record': record,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digestAlgorithmType: pulumi.decodeInput(
        map['digestAlgorithmType'],
        pulumi.decodeInt,
      ),
      digestValue: pulumi.decodeInput(map['digestValue'], pulumi.decodeString),
      record: pulumi.decodeInput(map['record'], pulumi.decodeString),
    );
  }
}
