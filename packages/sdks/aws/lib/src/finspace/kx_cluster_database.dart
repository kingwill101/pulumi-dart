// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kx_cluster_database_cache_configuration.dart';

class const KxClusterDatabase({
  /// Configuration details for the disk cache to increase performance reading from a KX database mounted to the cluster. See `cacheConfigurations` Block.
  final pulumi.Input<List<KxClusterDatabaseCacheConfiguration>?>?
  cacheConfigurations,

  /// Unique identifier of the changeset that is associated with the cluster.
  final pulumi.Input<String?>? changesetId,

  /// Name of the KX database.
  required final pulumi.Input<String> databaseName,

  /// Name of the dataview to be used for caching historical data on disk. You cannot update to a different dataview name once a cluster is created. Use `lifecycle` `ignoreChanges` for database to prevent any undesirable behaviors.
  final pulumi.Input<String?>? dataviewName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<KxClusterDatabaseCacheConfiguration>,
            List<Map<String, dynamic>>
          >(
            cacheConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  KxClusterDatabaseCacheConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'changesetId': ?changesetId,
      'databaseName': databaseName,
      'dataviewName': ?dataviewName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheConfigurations: pulumi.decodeOptionalInput(
        map['cacheConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          KxClusterDatabaseCacheConfiguration.fromMap,
        ),
      ),
      changesetId: pulumi.decodeOptionalInput(
        map['changesetId'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      dataviewName: pulumi.decodeOptionalInput(
        map['dataviewName'],
        pulumi.decodeString,
      ),
    );
  }
}
