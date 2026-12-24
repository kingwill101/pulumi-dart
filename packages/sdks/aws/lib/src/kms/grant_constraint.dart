// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GrantConstraint({
  /// List of key-value pairs that must match the encryption context in subsequent cryptographic operation requests. The grant allows the operation only when the encryption context in the request is the same as the encryption context specified in this constraint. Conflicts with `encryptionContextSubset`.
  final pulumi.Input<Map<String, String>?>? encryptionContextEquals,

  /// List of key-value pairs that must be included in the encryption context of subsequent cryptographic operation requests. The grant allows the cryptographic operation only when the encryption context in the request includes the key-value pairs specified in this constraint, although it can include additional key-value pairs. Conflicts with `encryptionContextEquals`.
  final pulumi.Input<Map<String, String>?>? encryptionContextSubset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionContextEquals': ?encryptionContextEquals,
      'encryptionContextSubset': ?encryptionContextSubset,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionContextEquals: pulumi.decodeOptionalInput(
        map['encryptionContextEquals'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      encryptionContextSubset: pulumi.decodeOptionalInput(
        map['encryptionContextSubset'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
