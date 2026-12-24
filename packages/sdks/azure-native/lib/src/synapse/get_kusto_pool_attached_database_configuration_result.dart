// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'table_level_sharing_properties_response.dart';

/// Result data returned by getKustoPoolAttachedDatabaseConfiguration.
class const GetKustoPoolAttachedDatabaseConfigurationResult({
  /// The list of databases from the clusterResourceId which are currently attached to the kusto pool.
  final List<String>? attachedDatabaseNames,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The name of the database which you would like to attach, use * if you want to follow all current and future databases.
  final String? databaseName,

  /// The default principals modification kind
  final String? defaultPrincipalsModificationKind,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The resource id of the kusto pool where the databases you would like to attach reside.
  final String? kustoPoolResourceId,

  /// Resource location.
  final String? location,

  /// The name of the resource
  final String? name,

  /// The provisioned state of the resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Table level sharing specifications
  final TableLevelSharingPropertiesResponse? tableLevelSharingProperties,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedDatabaseNames': ?attachedDatabaseNames,
      'azureApiVersion': ?azureApiVersion,
      'databaseName': ?databaseName,
      'defaultPrincipalsModificationKind': ?defaultPrincipalsModificationKind,
      'id': ?id,
      'kustoPoolResourceId': ?kustoPoolResourceId,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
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
      databaseName: pulumi.decodeOptional(
        map['databaseName'],
        pulumi.decodeString,
      ),
      defaultPrincipalsModificationKind: pulumi.decodeOptional(
        map['defaultPrincipalsModificationKind'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kustoPoolResourceId: pulumi.decodeOptional(
        map['kustoPoolResourceId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tableLevelSharingProperties: pulumi.decodeNullableObject(
        map['tableLevelSharingProperties'],
        TableLevelSharingPropertiesResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
