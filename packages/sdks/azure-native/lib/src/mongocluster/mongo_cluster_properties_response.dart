// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'administrator_properties_response.dart';
import 'backup_properties_response.dart';
import 'compute_properties_response.dart';
import 'high_availability_properties_response.dart';
import 'private_endpoint_connection_response.dart';
import 'replication_properties_response.dart';
import 'sharding_properties_response.dart';
import 'storage_properties_response.dart';

/// The properties of a mongo cluster.
class const MongoClusterPropertiesResponse({
  /// The local administrator properties for the mongo cluster.
  final pulumi.Input<AdministratorPropertiesResponse?>? administrator,

  /// The backup properties of the mongo cluster.
  final pulumi.Input<BackupPropertiesResponse?>? backup,

  /// The status of the mongo cluster.
  required final pulumi.Input<String> clusterStatus,

  /// The compute properties of the mongo cluster.
  final pulumi.Input<ComputePropertiesResponse?>? compute,

  /// The default mongo connection string for the cluster.
  required final pulumi.Input<String> connectionString,

  /// The high availability properties of the mongo cluster.
  final pulumi.Input<HighAvailabilityPropertiesResponse?>? highAvailability,

  /// The infrastructure version the cluster is provisioned on.
  required final pulumi.Input<String> infrastructureVersion,

  /// List of private endpoint connections.
  final pulumi.Input<List<String>?>? previewFeatures,

  /// List of private endpoint connections.
  required final pulumi.Input<List<PrivateEndpointConnectionResponse>>
  privateEndpointConnections,

  /// The provisioning state of the mongo cluster.
  required final pulumi.Input<String> provisioningState,

  /// Whether or not public endpoint access is allowed for this mongo cluster.
  final pulumi.Input<String?>? publicNetworkAccess,

  /// The replication properties for the mongo cluster
  required final pulumi.Input<ReplicationPropertiesResponse> replica,

  /// The Mongo DB server version. Defaults to the latest available version if not specified.
  final pulumi.Input<String?>? serverVersion,

  /// The sharding properties of the mongo cluster.
  final pulumi.Input<ShardingPropertiesResponse?>? sharding,

  /// The storage properties of the mongo cluster.
  final pulumi.Input<StoragePropertiesResponse?>? storage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrator':
          ?pulumi.Input.mapOptionalInputValue<
            AdministratorPropertiesResponse,
            Map<String, dynamic>
          >(administrator, (value) => value.toMap()),
      'backup':
          ?pulumi.Input.mapOptionalInputValue<
            BackupPropertiesResponse,
            Map<String, dynamic>
          >(backup, (value) => value.toMap()),
      'clusterStatus': clusterStatus,
      'compute':
          ?pulumi.Input.mapOptionalInputValue<
            ComputePropertiesResponse,
            Map<String, dynamic>
          >(compute, (value) => value.toMap()),
      'connectionString': connectionString,
      'highAvailability':
          ?pulumi.Input.mapOptionalInputValue<
            HighAvailabilityPropertiesResponse,
            Map<String, dynamic>
          >(highAvailability, (value) => value.toMap()),
      'infrastructureVersion': infrastructureVersion,
      'previewFeatures': ?previewFeatures,
      'privateEndpointConnections':
          pulumi.Input.mapInputValue<
            List<PrivateEndpointConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'replica':
          pulumi.Input.mapInputValue<
            ReplicationPropertiesResponse,
            Map<String, dynamic>
          >(replica, (value) => value.toMap()),
      'serverVersion': ?serverVersion,
      'sharding':
          ?pulumi.Input.mapOptionalInputValue<
            ShardingPropertiesResponse,
            Map<String, dynamic>
          >(sharding, (value) => value.toMap()),
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            StoragePropertiesResponse,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administrator: pulumi.decodeOptionalObjectInput(
        map['administrator'],
        AdministratorPropertiesResponse.fromMap,
      ),
      backup: pulumi.decodeOptionalObjectInput(
        map['backup'],
        BackupPropertiesResponse.fromMap,
      ),
      clusterStatus: pulumi.decodeInput(
        map['clusterStatus'],
        pulumi.decodeString,
      ),
      compute: pulumi.decodeOptionalObjectInput(
        map['compute'],
        ComputePropertiesResponse.fromMap,
      ),
      connectionString: pulumi.decodeInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      highAvailability: pulumi.decodeOptionalObjectInput(
        map['highAvailability'],
        HighAvailabilityPropertiesResponse.fromMap,
      ),
      infrastructureVersion: pulumi.decodeInput(
        map['infrastructureVersion'],
        pulumi.decodeString,
      ),
      previewFeatures: pulumi.decodeOptionalInput(
        map['previewFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateEndpointConnections: pulumi.decodeInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      replica: pulumi.decodeObjectInput(
        map['replica'],
        ReplicationPropertiesResponse.fromMap,
      ),
      serverVersion: pulumi.decodeOptionalInput(
        map['serverVersion'],
        pulumi.decodeString,
      ),
      sharding: pulumi.decodeOptionalObjectInput(
        map['sharding'],
        ShardingPropertiesResponse.fromMap,
      ),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        StoragePropertiesResponse.fromMap,
      ),
    );
  }
}
