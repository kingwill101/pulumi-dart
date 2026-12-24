// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_database_db_database_db_args_doc}
/// The set of arguments for DatabaseDb.
/// {@endtemplate}
/// {@macro pulumi_index_database_db_database_db_args_doc}
class const DatabaseDbArgs({
  /// The ID of the original source database cluster.
  required final pulumi.Input<String> clusterId,

  /// The name for the database.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clusterId': clusterId, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
