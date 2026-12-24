// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceServerSideEncryptionConfiguration({
  /// ARN of the AWS KMS key used to encrypt the resource.
  final pulumi.Input<String?>? kmsKeyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kmsKeyArn': ?kmsKeyArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
    );
  }
}
