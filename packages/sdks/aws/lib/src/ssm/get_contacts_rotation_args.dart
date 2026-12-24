// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ssm_get_contacts_rotation_get_contacts_rotation_args_doc}
/// Arguments for getContactsRotation.
/// {@endtemplate}
/// {@macro pulumi_ssm_get_contacts_rotation_get_contacts_rotation_args_doc}
class const GetContactsRotationArgs({
  /// ARN of the rotation.
  required final pulumi.Input<String> arn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': arn, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
