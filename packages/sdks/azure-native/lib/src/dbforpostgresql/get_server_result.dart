// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config_response.dart';
import 'backup_response.dart';
import 'cluster_response.dart';
import 'data_encryption_response.dart';
import 'high_availability_response.dart';
import 'maintenance_window_response.dart';
import 'network_response.dart';
import 'private_endpoint_connection_response.dart';
import 'replica_response.dart';
import 'sku_response.dart';
import 'storage_response.dart';
import 'system_data_response.dart';
import 'user_assigned_identity_response.dart';

/// Result data returned by getServer.
class GetServerResult {
  /// Name of the login designated as the first password based administrator assigned to your instance of PostgreSQL. Must be specified the first time that you enable password based authentication on a server. Once set to a given value, it cannot be changed for the rest of the life of a server. If you disable password based authentication on a server which had it enabled, this password based role isn't deleted.
  final String? administratorLogin;

  /// Authentication configuration properties of a server.
  final AuthConfigResponse? authConfig;

  /// Availability zone of a server.
  final String? availabilityZone;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Backup properties of a server.
  final BackupResponse? backup;

  /// Cluster properties of a server.
  final ClusterResponse? cluster;

  /// Data encryption properties of a server.
  final DataEncryptionResponse? dataEncryption;

  /// Fully qualified domain name of a server.
  final String? fullyQualifiedDomainName;

  /// High availability properties of a server.
  final HighAvailabilityResponse? highAvailability;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// User assigned managed identities assigned to the server.
  final UserAssignedIdentityResponse? identity;

  /// The geo-location where the resource lives
  final String? location;

  /// Maintenance window properties of a server.
  final MaintenanceWindowResponse? maintenanceWindow;

  /// Minor version of PostgreSQL database engine.
  final String? minorVersion;

  /// The name of the resource
  final String? name;

  /// Network properties of a server. Only required if you want your server to be integrated into a virtual network provided by customer.
  final NetworkResponse? network;

  /// List of private endpoint connections associated with the specified server.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections;

  /// Read replica properties of a server. Required only in case that you want to promote a server.
  final ReplicaResponse? replica;

  /// Maximum number of read replicas allowed for a server.
  final int? replicaCapacity;

  /// Role of the server in a replication set.
  final String? replicationRole;

  /// Compute tier and size of a server.
  final SkuResponse? sku;

  /// Identifier of the server to be used as the source of the new server. Required when 'createMode' is 'PointInTimeRestore', 'GeoRestore', 'Replica', or 'ReviveDropped'. This property is returned only when the target server is a read replica.
  final String? sourceServerResourceId;

  /// Possible states of a server.
  final String? state;

  /// Storage properties of a server.
  final StorageResponse? storage;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Major version of PostgreSQL database engine.
  final String? version;

  /// Creates a new [GetServerResult].
  /// [administratorLogin] Name of the login designated as the first password based administrator assigned to your instance of PostgreSQL. Must be specified the first time that you enable password based authentication on a server. Once set to a given value, it cannot be changed for the rest of the life of a server. If you disable password based authentication on a server which had it enabled, this password based role isn't deleted.
  /// [authConfig] Authentication configuration properties of a server.
  /// [availabilityZone] Availability zone of a server.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [backup] Backup properties of a server.
  /// [cluster] Cluster properties of a server.
  /// [dataEncryption] Data encryption properties of a server.
  /// [fullyQualifiedDomainName] Fully qualified domain name of a server.
  /// [highAvailability] High availability properties of a server.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [identity] User assigned managed identities assigned to the server.
  /// [location] The geo-location where the resource lives
  /// [maintenanceWindow] Maintenance window properties of a server.
  /// [minorVersion] Minor version of PostgreSQL database engine.
  /// [name] The name of the resource
  /// [network] Network properties of a server. Only required if you want your server to be integrated into a virtual network provided by customer.
  /// [privateEndpointConnections] List of private endpoint connections associated with the specified server.
  /// [replica] Read replica properties of a server. Required only in case that you want to promote a server.
  /// [replicaCapacity] Maximum number of read replicas allowed for a server.
  /// [replicationRole] Role of the server in a replication set.
  /// [sku] Compute tier and size of a server.
  /// [sourceServerResourceId] Identifier of the server to be used as the source of the new server. Required when 'createMode' is 'PointInTimeRestore', 'GeoRestore', 'Replica', or 'ReviveDropped'. This property is returned only when the target server is a read replica.
  /// [state] Possible states of a server.
  /// [storage] Storage properties of a server.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [version] Major version of PostgreSQL database engine.
  new({
    this.administratorLogin,
    this.authConfig,
    String? availabilityZone,
    this.azureApiVersion,
    this.backup,
    this.cluster,
    this.dataEncryption,
    this.fullyQualifiedDomainName,
    this.highAvailability,
    this.id,
    this.identity,
    this.location,
    this.maintenanceWindow,
    this.minorVersion,
    this.name,
    this.network,
    this.privateEndpointConnections,
    this.replica,
    this.replicaCapacity,
    this.replicationRole,
    this.sku,
    this.sourceServerResourceId,
    this.state,
    this.storage,
    this.systemData,
    this.tags,
    this.type,
    this.version,
  }) : availabilityZone = availabilityZone ?? '';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': ?administratorLogin,
      'authConfig': ?authConfig?.toMap(),
      'availabilityZone': ?availabilityZone,
      'azureApiVersion': ?azureApiVersion,
      'backup': ?backup?.toMap(),
      'cluster': ?cluster?.toMap(),
      'dataEncryption': ?dataEncryption?.toMap(),
      'fullyQualifiedDomainName': ?fullyQualifiedDomainName,
      'highAvailability': ?highAvailability?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'maintenanceWindow': ?maintenanceWindow?.toMap(),
      'minorVersion': ?minorVersion,
      'name': ?name,
      'network': ?network?.toMap(),
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'replica': ?replica?.toMap(),
      'replicaCapacity': ?replicaCapacity,
      'replicationRole': ?replicationRole,
      'sku': ?sku?.toMap(),
      'sourceServerResourceId': ?sourceServerResourceId,
      'state': ?state,
      'storage': ?storage?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorLogin: pulumi.decodeOptional(
        map['administratorLogin'],
        pulumi.decodeString,
      ),
      authConfig: pulumi.decodeNullableObject(
        map['authConfig'],
        AuthConfigResponse.fromMap,
      ),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      backup: pulumi.decodeNullableObject(
        map['backup'],
        BackupResponse.fromMap,
      ),
      cluster: pulumi.decodeNullableObject(
        map['cluster'],
        ClusterResponse.fromMap,
      ),
      dataEncryption: pulumi.decodeNullableObject(
        map['dataEncryption'],
        DataEncryptionResponse.fromMap,
      ),
      fullyQualifiedDomainName: pulumi.decodeOptional(
        map['fullyQualifiedDomainName'],
        pulumi.decodeString,
      ),
      highAvailability: pulumi.decodeNullableObject(
        map['highAvailability'],
        HighAvailabilityResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        UserAssignedIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maintenanceWindow: pulumi.decodeNullableObject(
        map['maintenanceWindow'],
        MaintenanceWindowResponse.fromMap,
      ),
      minorVersion: pulumi.decodeOptional(
        map['minorVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeNullableObject(
        map['network'],
        NetworkResponse.fromMap,
      ),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      replica: pulumi.decodeNullableObject(
        map['replica'],
        ReplicaResponse.fromMap,
      ),
      replicaCapacity: pulumi.decodeOptional(
        map['replicaCapacity'],
        pulumi.decodeInt,
      ),
      replicationRole: pulumi.decodeOptional(
        map['replicationRole'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      sourceServerResourceId: pulumi.decodeOptional(
        map['sourceServerResourceId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      storage: pulumi.decodeNullableObject(
        map['storage'],
        StorageResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
