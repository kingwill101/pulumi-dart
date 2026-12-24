// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_database_instance_get_database_instance_args_doc}
/// Arguments for getDatabaseInstance.
/// {@endtemplate}
/// {@macro pulumi_sql_get_database_instance_get_database_instance_args_doc}
class const GetDatabaseInstanceArgs({
  /// The name of the instance.
  required final pulumi.Input<String> name,

  /// The ID of the project in which the resource belongs.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
