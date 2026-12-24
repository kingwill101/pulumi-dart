// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_database_replica_get_database_replica_args_doc}
/// Arguments for getDatabaseReplica.
/// {@endtemplate}
/// {@macro pulumi_index_get_database_replica_get_database_replica_args_doc}
class const GetDatabaseReplicaArgs({
  /// The ID of the original source database cluster.
  required final pulumi.Input<String> clusterId,

  /// The name for the database replica.
  required final pulumi.Input<String> name,

  /// A list of tag names to be applied to the database replica.
  final pulumi.Input<List<String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'name': name,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
