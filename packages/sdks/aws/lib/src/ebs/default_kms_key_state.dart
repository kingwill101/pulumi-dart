// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DefaultKmsKey resources.
class const DefaultKmsKeyState({
  /// ARN of the KMS customer master key (CMK) to use to encrypt the EBS volume.
  final pulumi.Input<String?>? keyArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyArn': ?keyArn, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyArn: pulumi.decodeOptionalInput(map['keyArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
