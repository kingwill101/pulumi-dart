// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_db_database_info_response.dart';

/// Describes a MongoDB data source
class const MongoDbClusterInfoResponse({
  /// A list of non-system databases in the cluster
  required final pulumi.Input<List<MongoDbDatabaseInfoResponse>> databases,

  /// Whether the cluster supports sharded collections
  required final pulumi.Input<bool> supportsSharding,

  /// The type of data source
  required final pulumi.Input<String> type,

  /// The version of the data source in the form x.y.z (e.g. 3.6.7). Not used if Type is BlobContainer.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databases':
          pulumi.Input.mapInputValue<
            List<MongoDbDatabaseInfoResponse>,
            List<Map<String, dynamic>>
          >(
            databases,
            (value) =>
                pulumi.Input.encodeList<
                  MongoDbDatabaseInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'supportsSharding': supportsSharding,
      'type': type,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databases: pulumi.decodeInput(
        map['databases'],
        (value) =>
            pulumi.decodeObjectList(value, MongoDbDatabaseInfoResponse.fromMap),
      ),
      supportsSharding: pulumi.decodeInput(
        map['supportsSharding'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
