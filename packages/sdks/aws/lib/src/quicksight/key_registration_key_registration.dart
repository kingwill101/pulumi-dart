// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KeyRegistrationKeyRegistration({
  /// Whether the key is set as the default key for encryption and decryption use.
  final pulumi.Input<bool?>? defaultKey,

  /// ARN of the AWS KMS key that is registered for encryption and decryption use.
  required final pulumi.Input<String> keyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'defaultKey': ?defaultKey, 'keyArn': keyArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultKey: pulumi.decodeOptionalInput(
        map['defaultKey'],
        pulumi.decodeBool,
      ),
      keyArn: pulumi.decodeInput(map['keyArn'], pulumi.decodeString),
    );
  }
}
