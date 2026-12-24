// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_biglake_get_iceberg_table_iam_policy_get_iceberg_table_iam_policy_args_doc}
/// Arguments for getIcebergTableIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_biglake_get_iceberg_table_iam_policy_get_iceberg_table_iam_policy_args_doc}
class const GetIcebergTableIamPolicyArgs({
  /// The name of the IcebergCatalog.
  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> catalog,

  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> name,

  /// The parent namespace of the table.
  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> namespace,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the project will be parsed from the identifier of the parent resource. If no project is provided in the parent identifier and no project is specified, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalog': catalog,
      'name': name,
      'namespace': namespace,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalog: pulumi.decodeInput(map['catalog'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
