// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vector_database_config.dart';

/// {@template pulumi_index_vector_database_vector_database_args_doc}
/// The set of arguments for VectorDatabase.
/// {@endtemplate}
/// {@macro pulumi_index_vector_database_vector_database_args_doc}
class const VectorDatabaseArgs({
  /// Advanced configuration for the vector database. The structure is documented below.
  final pulumi.Input<VectorDatabaseConfig?>? config,

  /// The name of the vector database. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the project that the vector database is assigned to. If excluded, the database will be assigned to your default project. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The slug identifier for the region where the vector database will be created (ex. `nyc1`). Changing this forces a new resource to be created.
  required final pulumi.Input<String> region,

  /// The slug identifier representing the size of the vector database (ex. `db-s-1vcpu-1gb`).
  required final pulumi.Input<String> size,

  /// A list of tag names to be applied to the vector database.
  final pulumi.Input<List<String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            VectorDatabaseConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'name': ?name,
      'projectId': ?projectId,
      'region': region,
      'size': size,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        VectorDatabaseConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
