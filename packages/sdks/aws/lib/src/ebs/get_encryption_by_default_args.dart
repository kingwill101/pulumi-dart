// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ebs_get_encryption_by_default_get_encryption_by_default_args_doc}
/// Arguments for getEncryptionByDefault.
/// {@endtemplate}
/// {@macro pulumi_ebs_get_encryption_by_default_get_encryption_by_default_args_doc}
class const GetEncryptionByDefaultArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
