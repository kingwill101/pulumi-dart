// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ssoadmin_get_permission_sets_get_permission_sets_args_doc}
/// Arguments for getPermissionSets.
/// {@endtemplate}
/// {@macro pulumi_ssoadmin_get_permission_sets_get_permission_sets_args_doc}
class const GetPermissionSetsArgs({
  /// ARN of the SSO Instance associated with the permission set.
  required final pulumi.Input<String> instanceArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instanceArn': instanceArn, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceArn: pulumi.decodeInput(map['instanceArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
