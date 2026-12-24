// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_database_cluster_get_database_cluster_args_doc}
/// Arguments for getDatabaseCluster.
/// {@endtemplate}
/// {@macro pulumi_index_get_database_cluster_get_database_cluster_args_doc}
class const GetDatabaseClusterArgs({
  /// The name of the database cluster.
  required final pulumi.Input<String> name,
  final pulumi.Input<List<String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'tags': ?tags};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
