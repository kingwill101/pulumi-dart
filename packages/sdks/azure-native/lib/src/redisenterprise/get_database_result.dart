// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_properties_response_geo_replication.dart';
import 'module_response.dart';
import 'persistence_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDatabase.
class const GetDatabaseResult({
  /// This property can be Enabled/Disabled to allow or deny access with the current access keys. Can be updated even after database is created.
  final String? accessKeysAuthentication,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Specifies whether redis clients can connect using TLS-encrypted or plaintext redis protocols. Default is TLS-encrypted.
  final String? clientProtocol,

  /// Clustering policy - default is OSSCluster. This property can be updated only if the current value is NoCluster. If the value is OSSCluster or EnterpriseCluster, it cannot be updated without deleting the database.
  final String? clusteringPolicy,

  /// Option to defer upgrade when newest version is released - default is NotDeferred. Learn more: https://aka.ms/redisversionupgrade
  final String? deferUpgrade,

  /// Redis eviction policy - default is VolatileLRU
  final String? evictionPolicy,

  /// Optional set of properties to configure geo replication for this database.
  final DatabasePropertiesResponseGeoReplication? geoReplication,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Optional set of redis modules to enable in this database - modules can only be added at creation time.
  final List<ModuleResponse>? modules,

  /// The name of the resource
  final String? name,

  /// Persistence settings
  final PersistenceResponse? persistence,

  /// TCP port of the database endpoint. Specified at create time. Defaults to an available port.
  final int? port,

  /// Current provisioning status of the database
  final String? provisioningState,

  /// Version of Redis the database is running on, e.g. '6.0'
  final String? redisVersion,

  /// Current resource status of the database
  final String? resourceState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeysAuthentication': ?accessKeysAuthentication,
      'azureApiVersion': ?azureApiVersion,
      'clientProtocol': ?clientProtocol,
      'clusteringPolicy': ?clusteringPolicy,
      'deferUpgrade': ?deferUpgrade,
      'evictionPolicy': ?evictionPolicy,
      'geoReplication': ?geoReplication?.toMap(),
      'id': ?id,
      'modules': ?switch (modules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ModuleResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'persistence': ?persistence?.toMap(),
      'port': ?port,
      'provisioningState': ?provisioningState,
      'redisVersion': ?redisVersion,
      'resourceState': ?resourceState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeysAuthentication: pulumi.decodeOptional(
        map['accessKeysAuthentication'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clientProtocol: pulumi.decodeOptional(
        map['clientProtocol'],
        pulumi.decodeString,
      ),
      clusteringPolicy: pulumi.decodeOptional(
        map['clusteringPolicy'],
        pulumi.decodeString,
      ),
      deferUpgrade: pulumi.decodeOptional(
        map['deferUpgrade'],
        pulumi.decodeString,
      ),
      evictionPolicy: pulumi.decodeOptional(
        map['evictionPolicy'],
        pulumi.decodeString,
      ),
      geoReplication: pulumi.decodeNullableObject(
        map['geoReplication'],
        DatabasePropertiesResponseGeoReplication.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modules: pulumi.decodeOptional(
        map['modules'],
        (value) => pulumi.decodeObjectList(value, ModuleResponse.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      persistence: pulumi.decodeNullableObject(
        map['persistence'],
        PersistenceResponse.fromMap,
      ),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      redisVersion: pulumi.decodeOptional(
        map['redisVersion'],
        pulumi.decodeString,
      ),
      resourceState: pulumi.decodeOptional(
        map['resourceState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
