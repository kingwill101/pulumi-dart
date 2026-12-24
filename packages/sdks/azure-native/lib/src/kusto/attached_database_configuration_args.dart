// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_level_sharing_properties.dart';

/// {@template pulumi_kusto_attached_database_configuration_args_doc}
/// The set of arguments for AttachedDatabaseConfiguration.
/// {@endtemplate}
/// {@macro pulumi_kusto_attached_database_configuration_args_doc}
class const AttachedDatabaseConfigurationArgs({
  /// The name of the attached database configuration.
  final pulumi.Input<String?>? attachedDatabaseConfigurationName,

  /// The name of the Kusto cluster.
  required final pulumi.Input<String> clusterName,

  /// The resource id of the cluster where the databases you would like to attach reside.
  required final pulumi.Input<String> clusterResourceId,

  /// The name of the database which you would like to attach, use * if you want to follow all current and future databases.
  required final pulumi.Input<String> databaseName,

  /// Overrides the original database name. Relevant only when attaching to a specific database.
  final pulumi.Input<String?>? databaseNameOverride,

  /// Adds a prefix to the attached databases name. When following an entire cluster, that prefix would be added to all of the databases original names from leader cluster.
  final pulumi.Input<String?>? databaseNamePrefix,

  /// The default principals modification kind
  required final pulumi.Input<dynamic> defaultPrincipalsModificationKind,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Table level sharing specifications
  final pulumi.Input<TableLevelSharingProperties?>? tableLevelSharingProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedDatabaseConfigurationName': ?attachedDatabaseConfigurationName,
      'clusterName': clusterName,
      'clusterResourceId': clusterResourceId,
      'databaseName': databaseName,
      'databaseNameOverride': ?databaseNameOverride,
      'databaseNamePrefix': ?databaseNamePrefix,
      'defaultPrincipalsModificationKind': defaultPrincipalsModificationKind,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tableLevelSharingProperties':
          ?pulumi.Input.mapOptionalInputValue<
            TableLevelSharingProperties,
            Map<String, dynamic>
          >(tableLevelSharingProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedDatabaseConfigurationName: pulumi.decodeOptionalInput(
        map['attachedDatabaseConfigurationName'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      clusterResourceId: pulumi.decodeInput(
        map['clusterResourceId'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      databaseNameOverride: pulumi.decodeOptionalInput(
        map['databaseNameOverride'],
        pulumi.decodeString,
      ),
      databaseNamePrefix: pulumi.decodeOptionalInput(
        map['databaseNamePrefix'],
        pulumi.decodeString,
      ),
      defaultPrincipalsModificationKind: pulumi.decodeInput(
        map['defaultPrincipalsModificationKind'],
        (value) => value,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tableLevelSharingProperties: pulumi.decodeOptionalObjectInput(
        map['tableLevelSharingProperties'],
        TableLevelSharingProperties.fromMap,
      ),
    );
  }
}
