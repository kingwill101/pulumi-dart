// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_get_instance_profiles_get_instance_profiles_args_doc}
/// Arguments for getInstanceProfiles.
/// {@endtemplate}
/// {@macro pulumi_iam_get_instance_profiles_get_instance_profiles_args_doc}
class const GetInstanceProfilesArgs({
  /// IAM role name.
  required final pulumi.Input<String> roleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'roleName': roleName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roleName: pulumi.decodeInput(map['roleName'], pulumi.decodeString),
    );
  }
}
