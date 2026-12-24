// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_response.dart';
import 'data_encryption_response.dart';
import 'high_availability_response.dart';
import 'import_source_properties_response.dart';
import 'maintenance_window_response.dart';
import 'my_sqlserver_identity_response.dart';
import 'my_sqlserver_sku_response.dart';
import 'network_response.dart';
import 'private_endpoint_connection_response.dart';
import 'storage_response.dart';
import 'system_data_response.dart';

/// Result data returned by getServer.
class const GetServerResult({
  /// The administrator's login name of a server. Can only be specified when the server is being created (and is required for creation).
  final String? administratorLogin,

  /// availability Zone information of the server.
  final String? availabilityZone,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Backup related properties of a server.
  final BackupResponse? backup,

  /// The Data Encryption for CMK.
  final DataEncryptionResponse? dataEncryption,

  /// The fully qualified domain name of a server.
  final String? fullyQualifiedDomainName,

  /// High availability related properties of a server.
  final HighAvailabilityResponse? highAvailability,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The cmk identity for the server.
  final MySQLServerIdentityResponse? identity,

  /// Source properties for import from storage.
  final ImportSourcePropertiesResponse? importSourceProperties,

  /// The geo-location where the resource lives
  final String? location,

  /// Maintenance window of a server.
  final MaintenanceWindowResponse? maintenanceWindow,

  /// The name of the resource
  final String? name,

  /// Network related properties of a server.
  final NetworkResponse? network,

  /// PrivateEndpointConnections related properties of a server.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections,

  /// The maximum number of replicas that a primary server can have.
  final int? replicaCapacity,

  /// The replication role.
  final String? replicationRole,

  /// The SKU (pricing tier) of the server.
  final MySQLServerSkuResponse? sku,

  /// The source MySQL server id.
  final String? sourceServerResourceId,

  /// The state of a server.
  final String? state,

  /// Storage related properties of a server.
  final StorageResponse? storage,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Server version.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': ?administratorLogin,
      'availabilityZone': ?availabilityZone,
      'azureApiVersion': ?azureApiVersion,
      'backup': ?backup?.toMap(),
      'dataEncryption': ?dataEncryption?.toMap(),
      'fullyQualifiedDomainName': ?fullyQualifiedDomainName,
      'highAvailability': ?highAvailability?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'importSourceProperties': ?importSourceProperties?.toMap(),
      'location': ?location,
      'maintenanceWindow': ?maintenanceWindow?.toMap(),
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
        MySQLServerIdentityResponse.fromMap,
      ),
      importSourceProperties: pulumi.decodeNullableObject(
        map['importSourceProperties'],
        ImportSourcePropertiesResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maintenanceWindow: pulumi.decodeNullableObject(
        map['maintenanceWindow'],
        MaintenanceWindowResponse.fromMap,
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
      replicaCapacity: pulumi.decodeOptional(
        map['replicaCapacity'],
        pulumi.decodeInt,
      ),
      replicationRole: pulumi.decodeOptional(
        map['replicationRole'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        MySQLServerSkuResponse.fromMap,
      ),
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
