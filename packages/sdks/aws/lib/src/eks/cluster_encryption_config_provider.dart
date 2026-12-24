// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterEncryptionConfigProvider({
  /// ARN of the KMS customer master key (CMK). The CMK must be symmetric, created in the same region as the cluster, and if the CMK was created in a different account, the user must have access to the CMK. For more information, see [Allowing Users in Other Accounts to Use a CMK in the KMS Developer Guide](https://docs.aws.amazon.com/kms/latest/developerguide/key-policy-modifying-external-accounts.html).
  required final pulumi.Input<String> keyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyArn': keyArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(keyArn: pulumi.decodeInput(map['keyArn'], pulumi.decodeString));
  }
}
