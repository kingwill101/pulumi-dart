// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_properties.dart';

/// {@template pulumi_kusto_read_write_database_args_doc}
/// The set of arguments for ReadWriteDatabase.
/// {@endtemplate}
/// {@macro pulumi_kusto_read_write_database_args_doc}
class const ReadWriteDatabaseArgs({
  /// By default, any user who run operation on a database become an Admin on it. This property allows the caller to exclude the caller from Admins list.
  final pulumi.Input<String?>? callerRole,

  /// The name of the Kusto cluster.
  required final pulumi.Input<String> clusterName,

  /// The name of the database in the Kusto cluster.
  final pulumi.Input<String?>? databaseName,

  /// The time the data should be kept in cache for fast queries in TimeSpan.
  final pulumi.Input<String?>? hotCachePeriod,

  /// KeyVault properties for the database encryption.
  final pulumi.Input<KeyVaultProperties?>? keyVaultProperties,

  /// Kind of the database
  /// Expected value is 'ReadWrite'.
  required final pulumi.Input<String> kind,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The time the data should be kept before it stops being accessible to queries in TimeSpan.
  final pulumi.Input<String?>? softDeletePeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'callerRole': ?callerRole,
      'clusterName': clusterName,
      'databaseName': ?databaseName,
      'hotCachePeriod': ?hotCachePeriod,
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultProperties,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
      'kind': kind,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'softDeletePeriod': ?softDeletePeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      callerRole: pulumi.decodeOptionalInput(
        map['callerRole'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      hotCachePeriod: pulumi.decodeOptionalInput(
        map['hotCachePeriod'],
        pulumi.decodeString,
      ),
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        KeyVaultProperties.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      softDeletePeriod: pulumi.decodeOptionalInput(
        map['softDeletePeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
