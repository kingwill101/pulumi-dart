// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegistryEncryptionConfiguration({
  /// ARN of the customer-managed AWS KMS key used to encrypt the registry's content.
  required final pulumi.Input<String> kmsKeyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kmsKeyArn': kmsKeyArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyArn: pulumi.decodeInput(map['kmsKeyArn'], pulumi.decodeString),
    );
  }
}
