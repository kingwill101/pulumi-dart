// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_get_group_get_group_args_doc}
/// Arguments for getGroup.
/// {@endtemplate}
/// {@macro pulumi_iam_get_group_get_group_args_doc}
class const GetGroupArgs({
  /// Friendly IAM group name to match.
  required final pulumi.Input<String> groupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupName': groupName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
    );
  }
}
