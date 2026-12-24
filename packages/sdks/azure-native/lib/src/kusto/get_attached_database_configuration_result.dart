// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_level_sharing_properties_response.dart';

/// Result data returned by getAttachedDatabaseConfiguration.
class const GetAttachedDatabaseConfigurationResult({
  /// The list of databases from the clusterResourceId which are currently attached to the cluster.
  final List<String>? attachedDatabaseNames,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The resource id of the cluster where the databases you would like to attach reside.
  final String? clusterResourceId,

  /// The name of the database which you would like to attach, use * if you want to follow all current and future databases.
  final String? databaseName,

  /// Overrides the original database name. Relevant only when attaching to a specific database.
  final String? databaseNameOverride,

  /// Adds a prefix to the attached databases name. When following an entire cluster, that prefix would be added to all of the databases original names from leader cluster.
  final String? databaseNamePrefix,

  /// The default principals modification kind
  final String? defaultPrincipalsModificationKind,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Resource location.
  final String? location,

  /// The name of the resource
  final String? name,

  /// The provisioned state of the resource.
  final String? provisioningState,

  /// Table level sharing specifications
  final TableLevelSharingPropertiesResponse? tableLevelSharingProperties,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedDatabaseNames': ?attachedDatabaseNames,
      'azureApiVersion': ?azureApiVersion,
      'clusterResourceId': ?clusterResourceId,
      'databaseName': ?databaseName,
      'databaseNameOverride': ?databaseNameOverride,
      'databaseNamePrefix': ?databaseNamePrefix,
      'defaultPrincipalsModificationKind': ?defaultPrincipalsModificationKind,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'tableLevelSharingProperties': ?tableLevelSharingProperties?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedDatabaseNames: pulumi.decodeOptional(
        map['attachedDatabaseNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clusterResourceId: pulumi.decodeOptional(
        map['clusterResourceId'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptional(
        map['databaseName'],
        pulumi.decodeString,
      ),
      databaseNameOverride: pulumi.decodeOptional(
        map['databaseNameOverride'],
        pulumi.decodeString,
      ),
      databaseNamePrefix: pulumi.decodeOptional(
        map['databaseNamePrefix'],
        pulumi.decodeString,
      ),
      defaultPrincipalsModificationKind: pulumi.decodeOptional(
        map['defaultPrincipalsModificationKind'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      tableLevelSharingProperties: pulumi.decodeNullableObject(
        map['tableLevelSharingProperties'],
        TableLevelSharingPropertiesResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
