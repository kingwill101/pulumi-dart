// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'administrator_properties.dart';
import 'compute_properties.dart';
import 'high_availability_properties.dart';
import 'mongo_cluster_replica_parameters.dart';
import 'mongo_cluster_restore_parameters.dart';
import 'sharding_properties.dart';
import 'storage_properties.dart';

/// The properties of a mongo cluster.
class const MongoClusterProperties({
  /// The local administrator properties for the mongo cluster.
  final pulumi.Input<AdministratorProperties?>? administrator,

  /// The compute properties of the mongo cluster.
  final pulumi.Input<ComputeProperties?>? compute,

  /// The mode to create a mongo cluster.
  final pulumi.Input<dynamic>? createMode,

  /// The high availability properties of the mongo cluster.
  final pulumi.Input<HighAvailabilityProperties?>? highAvailability,

  /// List of private endpoint connections.
  final pulumi.Input<List<dynamic>?>? previewFeatures,

  /// Whether or not public endpoint access is allowed for this mongo cluster.
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// The parameters to create a replica mongo cluster.
  final pulumi.Input<MongoClusterReplicaParameters?>? replicaParameters,

  /// The parameters to create a point-in-time restore mongo cluster.
  final pulumi.Input<MongoClusterRestoreParameters?>? restoreParameters,

  /// The Mongo DB server version. Defaults to the latest available version if not specified.
  final pulumi.Input<String?>? serverVersion,

  /// The sharding properties of the mongo cluster.
  final pulumi.Input<ShardingProperties?>? sharding,

  /// The storage properties of the mongo cluster.
  final pulumi.Input<StorageProperties?>? storage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrator':
          ?pulumi.Input.mapOptionalInputValue<
            AdministratorProperties,
            Map<String, dynamic>
          >(administrator, (value) => value.toMap()),
      'compute':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeProperties,
            Map<String, dynamic>
          >(compute, (value) => value.toMap()),
      'createMode': ?createMode,
      'highAvailability':
          ?pulumi.Input.mapOptionalInputValue<
            HighAvailabilityProperties,
            Map<String, dynamic>
          >(highAvailability, (value) => value.toMap()),
      'previewFeatures': ?previewFeatures,
      'publicNetworkAccess': ?publicNetworkAccess,
      'replicaParameters':
          ?pulumi.Input.mapOptionalInputValue<
            MongoClusterReplicaParameters,
            Map<String, dynamic>
          >(replicaParameters, (value) => value.toMap()),
      'restoreParameters':
          ?pulumi.Input.mapOptionalInputValue<
            MongoClusterRestoreParameters,
            Map<String, dynamic>
          >(restoreParameters, (value) => value.toMap()),
      'serverVersion': ?serverVersion,
      'sharding':
          ?pulumi.Input.mapOptionalInputValue<
            ShardingProperties,
            Map<String, dynamic>
          >(sharding, (value) => value.toMap()),
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            StorageProperties,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administrator: pulumi.decodeOptionalObjectInput(
        map['administrator'],
        AdministratorProperties.fromMap,
      ),
      compute: pulumi.decodeOptionalObjectInput(
        map['compute'],
        ComputeProperties.fromMap,
      ),
      createMode: pulumi.decodeOptionalInput(
        map['createMode'],
        (value) => value,
      ),
      highAvailability: pulumi.decodeOptionalObjectInput(
        map['highAvailability'],
        HighAvailabilityProperties.fromMap,
      ),
      previewFeatures: pulumi.decodeOptionalInput(
        map['previewFeatures'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      replicaParameters: pulumi.decodeOptionalObjectInput(
        map['replicaParameters'],
        MongoClusterReplicaParameters.fromMap,
      ),
      restoreParameters: pulumi.decodeOptionalObjectInput(
        map['restoreParameters'],
        MongoClusterRestoreParameters.fromMap,
      ),
      serverVersion: pulumi.decodeOptionalInput(
        map['serverVersion'],
        pulumi.decodeString,
      ),
      sharding: pulumi.decodeOptionalObjectInput(
        map['sharding'],
        ShardingProperties.fromMap,
      ),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        StorageProperties.fromMap,
      ),
    );
  }
}
