// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_get_user_get_user_args_doc}
/// Arguments for getUser.
/// {@endtemplate}
/// {@macro pulumi_iam_get_user_get_user_args_doc}
class const GetUserArgs({
  /// Map of key-value pairs associated with the user.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Friendly IAM user name to match.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tags': ?tags, 'userName': userName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
