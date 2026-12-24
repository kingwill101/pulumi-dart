// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_properties_geo_replication.dart';
import 'module.dart';
import 'persistence.dart';

/// {@template pulumi_redisenterprise_database_args_doc}
/// The set of arguments for Database.
/// {@endtemplate}
/// {@macro pulumi_redisenterprise_database_args_doc}
class const DatabaseArgs({
  /// This property can be Enabled/Disabled to allow or deny access with the current access keys. Can be updated even after database is created.
  final pulumi.Input<dynamic>? accessKeysAuthentication,

  /// Specifies whether redis clients can connect using TLS-encrypted or plaintext redis protocols. Default is TLS-encrypted.
  final pulumi.Input<dynamic>? clientProtocol,

  /// The name of the Redis Enterprise cluster. Name must be 1-60 characters long. Allowed characters(A-Z, a-z, 0-9) and hyphen(-). There can be no leading nor trailing nor consecutive hyphens
  required final pulumi.Input<String> clusterName,

  /// Clustering policy - default is OSSCluster. This property can be updated only if the current value is NoCluster. If the value is OSSCluster or EnterpriseCluster, it cannot be updated without deleting the database.
  final pulumi.Input<dynamic>? clusteringPolicy,

  /// The name of the Redis Enterprise database.
  final pulumi.Input<String?>? databaseName,

  /// Option to defer upgrade when newest version is released - default is NotDeferred. Learn more: https://aka.ms/redisversionupgrade
  final pulumi.Input<dynamic>? deferUpgrade,

  /// Redis eviction policy - default is VolatileLRU
  final pulumi.Input<dynamic>? evictionPolicy,

  /// Optional set of properties to configure geo replication for this database.
  final pulumi.Input<DatabasePropertiesGeoReplication?>? geoReplication,

  /// Optional set of redis modules to enable in this database - modules can only be added at creation time.
  final pulumi.Input<List<Module>?>? modules,

  /// Persistence settings
  final pulumi.Input<Persistence?>? persistence,

  /// TCP port of the database endpoint. Specified at create time. Defaults to an available port.
  final pulumi.Input<int?>? port,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeysAuthentication': ?accessKeysAuthentication,
      'clientProtocol': ?clientProtocol,
      'clusterName': clusterName,
      'clusteringPolicy': ?clusteringPolicy,
      'databaseName': ?databaseName,
      'deferUpgrade': ?deferUpgrade,
      'evictionPolicy': ?evictionPolicy,
      'geoReplication':
          ?pulumi.Input.mapOptionalInputValue<
            DatabasePropertiesGeoReplication,
            Map<String, dynamic>
          >(geoReplication, (value) => value.toMap()),
      'modules':
          ?pulumi.Input.mapOptionalInputValue<
            List<Module>,
            List<Map<String, dynamic>>
          >(
            modules,
            (value) => pulumi.Input.encodeList<Module, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'persistence':
          ?pulumi.Input.mapOptionalInputValue<
            Persistence,
            Map<String, dynamic>
          >(persistence, (value) => value.toMap()),
      'port': ?port,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeysAuthentication: pulumi.decodeOptionalInput(
        map['accessKeysAuthentication'],
        (value) => value,
      ),
      clientProtocol: pulumi.decodeOptionalInput(
        map['clientProtocol'],
        (value) => value,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      clusteringPolicy: pulumi.decodeOptionalInput(
        map['clusteringPolicy'],
        (value) => value,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      deferUpgrade: pulumi.decodeOptionalInput(
        map['deferUpgrade'],
        (value) => value,
      ),
      evictionPolicy: pulumi.decodeOptionalInput(
        map['evictionPolicy'],
        (value) => value,
      ),
      geoReplication: pulumi.decodeOptionalObjectInput(
        map['geoReplication'],
        DatabasePropertiesGeoReplication.fromMap,
      ),
      modules: pulumi.decodeOptionalInput(
        map['modules'],
        (value) => pulumi.decodeObjectList(value, Module.fromMap),
      ),
      persistence: pulumi.decodeOptionalObjectInput(
        map['persistence'],
        Persistence.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
