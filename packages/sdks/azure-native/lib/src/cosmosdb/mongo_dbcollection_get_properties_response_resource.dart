// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_index_response.dart';
import 'resource_restore_parameters_response.dart';

class const MongoDBCollectionGetPropertiesResponseResource({
  /// Analytical TTL.
  final pulumi.Input<int?>? analyticalStorageTtl,

  /// Enum to indicate the mode of resource creation.
  final pulumi.Input<String?>? createMode,

  /// A system generated property representing the resource etag required for optimistic concurrency control.
  required final pulumi.Input<String> etag,

  /// Name of the Cosmos DB MongoDB collection
  required final pulumi.Input<String> id,

  /// List of index keys
  final pulumi.Input<List<MongoIndexResponse>?>? indexes,

  /// Parameters to indicate the information about the restore
  final pulumi.Input<ResourceRestoreParametersResponse?>? restoreParameters,

  /// A system generated property. A unique identifier.
  required final pulumi.Input<String> rid,

  /// A key-value pair of shard keys to be applied for the request.
  final pulumi.Input<Map<String, String>?>? shardKey,

  /// A system generated property that denotes the last updated timestamp of the resource.
  required final pulumi.Input<double> ts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticalStorageTtl': ?analyticalStorageTtl,
      'createMode': ?createMode,
      'etag': etag,
      'id': id,
      'indexes':
          ?pulumi.Input.mapOptionalInputValue<
            List<MongoIndexResponse>,
            List<Map<String, dynamic>>
          >(
            indexes,
            (value) =>
                pulumi.Input.encodeList<
                  MongoIndexResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'restoreParameters':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRestoreParametersResponse,
            Map<String, dynamic>
          >(restoreParameters, (value) => value.toMap()),
      'rid': rid,
      'shardKey': ?shardKey,
      'ts': ts,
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
        pulumi.decodeString,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      indexes: pulumi.decodeOptionalInput(
        map['indexes'],
        (value) => pulumi.decodeObjectList(value, MongoIndexResponse.fromMap),
      ),
      restoreParameters: pulumi.decodeOptionalObjectInput(
        map['restoreParameters'],
        ResourceRestoreParametersResponse.fromMap,
      ),
      rid: pulumi.decodeInput(map['rid'], pulumi.decodeString),
      shardKey: pulumi.decodeOptionalInput(
        map['shardKey'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ts: pulumi.decodeInput(map['ts'], pulumi.decodeNumber),
    );
  }
}
