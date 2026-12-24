// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_database_user_get_database_user_args_doc}
/// Arguments for getDatabaseUser.
/// {@endtemplate}
/// {@macro pulumi_index_get_database_user_get_database_user_args_doc}
class const GetDatabaseUserArgs({
  /// The ID of the database cluster.
  required final pulumi.Input<String> clusterId,

  /// The name of the database user.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clusterId': clusterId, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
