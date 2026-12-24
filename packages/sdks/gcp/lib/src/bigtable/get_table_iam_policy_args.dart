// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bigtable_get_table_iam_policy_get_table_iam_policy_args_doc}
/// Arguments for getTableIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_bigtable_get_table_iam_policy_get_table_iam_policy_args_doc}
class const GetTableIamPolicyArgs({
  required final pulumi.Input<String> instanceName,

  /// The project in which the table belongs. If it
  /// is not provided, Terraform will use the provider default.
  final pulumi.Input<String?>? project,

  /// The name or relative resource id of the table to manage IAM policies for.
  required final pulumi.Input<String> table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceName': instanceName,
      'project': ?project,
      'table': table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
    );
  }
}
