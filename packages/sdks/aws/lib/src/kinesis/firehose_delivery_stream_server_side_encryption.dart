// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirehoseDeliveryStreamServerSideEncryption({
  /// Whether to enable encryption at rest. Default is `false`.
  final pulumi.Input<bool?>? enabled,

  /// ARN of the encryption key. Required when `keyType` is `CUSTOMER_MANAGED_CMK`.
  final pulumi.Input<String?>? keyArn,

  /// Type of encryption key. Default is `AWS_OWNED_CMK`. Valid values are `AWS_OWNED_CMK` and `CUSTOMER_MANAGED_CMK`.
  final pulumi.Input<String?>? keyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'keyArn': ?keyArn,
      'keyType': ?keyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      keyArn: pulumi.decodeOptionalInput(map['keyArn'], pulumi.decodeString),
      keyType: pulumi.decodeOptionalInput(map['keyType'], pulumi.decodeString),
    );
  }
}
