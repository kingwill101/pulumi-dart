// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_index.dart';
import 'resource_restore_parameters.dart';

/// Cosmos DB MongoDB collection resource object
class const MongoDBCollectionResource({
  /// Analytical TTL.
  final pulumi.Input<int?>? analyticalStorageTtl,

  /// Enum to indicate the mode of resource creation.
  final pulumi.Input<dynamic>? createMode,

  /// Name of the Cosmos DB MongoDB collection
  required final pulumi.Input<String> id,

  /// List of index keys
  final pulumi.Input<List<MongoIndex>?>? indexes,

  /// Parameters to indicate the information about the restore
  final pulumi.Input<ResourceRestoreParameters?>? restoreParameters,

  /// A key-value pair of shard keys to be applied for the request.
  final pulumi.Input<Map<String, String>?>? shardKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticalStorageTtl': ?analyticalStorageTtl,
      'createMode': ?createMode,
      'id': id,
      'indexes':
          ?pulumi.Input.mapOptionalInputValue<
            List<MongoIndex>,
            List<Map<String, dynamic>>
          >(
            indexes,
            (value) =>
                pulumi.Input.encodeList<MongoIndex, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'restoreParameters':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRestoreParameters,
            Map<String, dynamic>
          >(restoreParameters, (value) => value.toMap()),
      'shardKey': ?shardKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyticalStorageTtl: pulumi.decodeOptionalInput(
        map['analyticalStorageTtl'],
        pulumi.decodeInt,
      ),
      createMode: pulumi.decodeOptionalInput(
        map['createMode'],
        (value) => value,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      indexes: pulumi.decodeOptionalInput(
        map['indexes'],
        (value) => pulumi.decodeObjectList(value, MongoIndex.fromMap),
      ),
      restoreParameters: pulumi.decodeOptionalObjectInput(
        map['restoreParameters'],
        ResourceRestoreParameters.fromMap,
      ),
      shardKey: pulumi.decodeOptionalInput(
        map['shardKey'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
