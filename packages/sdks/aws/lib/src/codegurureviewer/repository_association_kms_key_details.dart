// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryAssociationKmsKeyDetails({
  /// Encryption option for a repository association. It is either owned by KMS (`AWS_OWNED_CMK`) or customer managed (`CUSTOMER_MANAGED_CMK`).
  final pulumi.Input<String?>? encryptionOption,

  /// The ID of the AWS KMS key that is associated with a repository association.
  final pulumi.Input<String?>? kmsKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionOption': ?encryptionOption,
      'kmsKeyId': ?kmsKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionOption: pulumi.decodeOptionalInput(
        map['encryptionOption'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
