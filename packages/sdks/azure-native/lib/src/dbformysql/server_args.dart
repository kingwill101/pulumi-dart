// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup.dart';
import 'data_encryption.dart';
import 'high_availability.dart';
import 'import_source_properties.dart';
import 'maintenance_window.dart';
import 'my_sqlserver_identity.dart';
import 'my_sqlserver_sku.dart';
import 'network.dart';
import 'storage.dart';

/// {@template pulumi_dbformysql_server_args_doc}
/// The set of arguments for Server.
/// {@endtemplate}
/// {@macro pulumi_dbformysql_server_args_doc}
class const ServerArgs({
  /// The administrator's login name of a server. Can only be specified when the server is being created (and is required for creation).
  final pulumi.Input<String?>? administratorLogin,

  /// The password of the administrator login (required for server creation).
  final pulumi.Input<String?>? administratorLoginPassword,

  /// availability Zone information of the server.
  final pulumi.Input<String?>? availabilityZone,

  /// Backup related properties of a server.
  final pulumi.Input<Backup?>? backup,

  /// The mode to create a new MySQL server.
  final pulumi.Input<dynamic>? createMode,

  /// The Data Encryption for CMK.
  final pulumi.Input<DataEncryption?>? dataEncryption,

  /// High availability related properties of a server.
  final pulumi.Input<HighAvailability?>? highAvailability,

  /// The cmk identity for the server.
  final pulumi.Input<MySQLServerIdentity?>? identity,

  /// Source properties for import from storage.
  final pulumi.Input<ImportSourceProperties?>? importSourceProperties,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Maintenance window of a server.
  final pulumi.Input<MaintenanceWindow?>? maintenanceWindow,

  /// Network related properties of a server.
  final pulumi.Input<Network?>? network,

  /// The replication role.
  final pulumi.Input<dynamic>? replicationRole,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Restore point creation time (ISO8601 format), specifying the time to restore from.
  final pulumi.Input<String?>? restorePointInTime,

  /// The name of the server.
  final pulumi.Input<String?>? serverName,

  /// The SKU (pricing tier) of the server.
  final pulumi.Input<MySQLServerSku?>? sku,

  /// The source MySQL server id.
  final pulumi.Input<String?>? sourceServerResourceId,

  /// Storage related properties of a server.
  final pulumi.Input<Storage?>? storage,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Server version.
  final pulumi.Input<dynamic>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': ?administratorLogin,
      'administratorLoginPassword': ?administratorLoginPassword,
      'availabilityZone': ?availabilityZone,
      'backup':
          ?pulumi.Input.mapOptionalInputValue<Backup, Map<String, dynamic>>(
            backup,
            (value) => value.toMap(),
          ),
      'createMode': ?createMode,
      'dataEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            DataEncryption,
            Map<String, dynamic>
          >(dataEncryption, (value) => value.toMap()),
      'highAvailability':
          ?pulumi.Input.mapOptionalInputValue<
            HighAvailability,
            Map<String, dynamic>
          >(highAvailability, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            MySQLServerIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'importSourceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ImportSourceProperties,
            Map<String, dynamic>
          >(importSourceProperties, (value) => value.toMap()),
      'location': ?location,
      'maintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            MaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'network':
          ?pulumi.Input.mapOptionalInputValue<Network, Map<String, dynamic>>(
            network,
            (value) => value.toMap(),
          ),
      'replicationRole': ?replicationRole,
      'resourceGroupName': resourceGroupName,
      'restorePointInTime': ?restorePointInTime,
      'serverName': ?serverName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            MySQLServerSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'sourceServerResourceId': ?sourceServerResourceId,
      'storage':
          ?pulumi.Input.mapOptionalInputValue<Storage, Map<String, dynamic>>(
            storage,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorLogin: pulumi.decodeOptionalInput(
        map['administratorLogin'],
        pulumi.decodeString,
      ),
      administratorLoginPassword: pulumi.decodeOptionalInput(
        map['administratorLoginPassword'],
        pulumi.decodeString,
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      backup: pulumi.decodeOptionalObjectInput(map['backup'], Backup.fromMap),
      createMode: pulumi.decodeOptionalInput(
        map['createMode'],
        (value) => value,
      ),
      dataEncryption: pulumi.decodeOptionalObjectInput(
        map['dataEncryption'],
        DataEncryption.fromMap,
      ),
      highAvailability: pulumi.decodeOptionalObjectInput(
        map['highAvailability'],
        HighAvailability.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        MySQLServerIdentity.fromMap,
      ),
      importSourceProperties: pulumi.decodeOptionalObjectInput(
        map['importSourceProperties'],
        ImportSourceProperties.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['maintenanceWindow'],
        MaintenanceWindow.fromMap,
      ),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        Network.fromMap,
      ),
      replicationRole: pulumi.decodeOptionalInput(
        map['replicationRole'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restorePointInTime: pulumi.decodeOptionalInput(
        map['restorePointInTime'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], MySQLServerSku.fromMap),
      sourceServerResourceId: pulumi.decodeOptionalInput(
        map['sourceServerResourceId'],
        pulumi.decodeString,
      ),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        Storage.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], (value) => value),
    );
  }
}
