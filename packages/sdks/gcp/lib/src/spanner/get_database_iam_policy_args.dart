// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_spanner_get_database_iam_policy_get_database_iam_policy_args_doc}
/// Arguments for getDatabaseIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_spanner_get_database_iam_policy_get_database_iam_policy_args_doc}
class const GetDatabaseIamPolicyArgs({
  /// The name of the Spanner database.
  required final pulumi.Input<String> database,

  /// The name of the Spanner instance the database belongs to.
  required final pulumi.Input<String> instance,

  /// The ID of the project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'instance': instance,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
