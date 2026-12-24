// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDomainEncryptionAtRest({
  /// Whether node to node encryption is enabled.
  required final pulumi.Input<bool> enabled,

  /// The KMS key ID used to encrypt data at rest.
  required final pulumi.Input<String> kmsKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'kmsKeyId': kmsKeyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      kmsKeyId: pulumi.decodeInput(map['kmsKeyId'], pulumi.decodeString),
    );
  }
}
