// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_get_instance_profile_get_instance_profile_args_doc}
/// Arguments for getInstanceProfile.
/// {@endtemplate}
/// {@macro pulumi_iam_get_instance_profile_get_instance_profile_args_doc}
class const GetInstanceProfileArgs({
  /// Friendly IAM instance profile name to match.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
