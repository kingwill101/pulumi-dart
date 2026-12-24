// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_databases_get_databases_args_doc}
/// Arguments for getDatabases.
/// {@endtemplate}
/// {@macro pulumi_sql_get_databases_get_databases_args_doc}
class const GetDatabasesArgs({
  /// The name of the Cloud SQL database instance in which the database belongs.
  required final pulumi.Input<String> instance,

  /// The ID of the project in which the instance belongs.
  ///
  /// &gt; **Note** This datasource performs client-side sorting to provide consistent ordering of the databases.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instance': instance, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
