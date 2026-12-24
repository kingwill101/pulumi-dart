// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_get_access_keys_get_access_keys_args_doc}
/// Arguments for getAccessKeys.
/// {@endtemplate}
/// {@macro pulumi_iam_get_access_keys_get_access_keys_args_doc}
class const GetAccessKeysArgs({
  /// Name of the IAM user associated with the access keys.
  required final pulumi.Input<String> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'user': user};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(user: pulumi.decodeInput(map['user'], pulumi.decodeString));
  }
}
