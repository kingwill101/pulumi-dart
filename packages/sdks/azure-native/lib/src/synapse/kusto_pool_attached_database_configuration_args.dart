// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_level_sharing_properties.dart';

/// {@template pulumi_synapse_kusto_pool_attached_database_configuration_args_doc}
/// The set of arguments for KustoPoolAttachedDatabaseConfiguration.
/// {@endtemplate}
/// {@macro pulumi_synapse_kusto_pool_attached_database_configuration_args_doc}
class const KustoPoolAttachedDatabaseConfigurationArgs({
  /// The name of the attached database configuration.
  final pulumi.Input<String?>? attachedDatabaseConfigurationName,

  /// The name of the database which you would like to attach, use * if you want to follow all current and future databases.
  required final pulumi.Input<String> databaseName,

  /// The default principals modification kind
  required final pulumi.Input<dynamic> defaultPrincipalsModificationKind,

  /// The name of the Kusto pool.
  required final pulumi.Input<String> kustoPoolName,

  /// The resource id of the kusto pool where the databases you would like to attach reside.
  required final pulumi.Input<String> kustoPoolResourceId,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Table level sharing specifications
  final pulumi.Input<TableLevelSharingProperties?>? tableLevelSharingProperties,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedDatabaseConfigurationName': ?attachedDatabaseConfigurationName,
      'databaseName': databaseName,
      'defaultPrincipalsModificationKind': defaultPrincipalsModificationKind,
      'kustoPoolName': kustoPoolName,
      'kustoPoolResourceId': kustoPoolResourceId,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tableLevelSharingProperties':
          ?pulumi.Input.mapOptionalInputValue<
            TableLevelSharingProperties,
            Map<String, dynamic>
          >(tableLevelSharingProperties, (value) => value.toMap()),
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedDatabaseConfigurationName: pulumi.decodeOptionalInput(
        map['attachedDatabaseConfigurationName'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      defaultPrincipalsModificationKind: pulumi.decodeInput(
        map['defaultPrincipalsModificationKind'],
        (value) => value,
      ),
      kustoPoolName: pulumi.decodeInput(
        map['kustoPoolName'],
        pulumi.decodeString,
      ),
      kustoPoolResourceId: pulumi.decodeInput(
        map['kustoPoolResourceId'],
        pulumi.decodeString,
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
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
