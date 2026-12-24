// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_statistics_response.dart';
import 'key_vault_properties_response.dart';
import 'suspension_details_response.dart';

/// Result data returned by getReadWriteDatabase.
class const GetReadWriteDatabaseResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The time the data should be kept in cache for fast queries in TimeSpan.
  final String? hotCachePeriod,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Indicates whether the database is followed.
  final bool? isFollowed,

  /// KeyVault properties for the database encryption.
  final KeyVaultPropertiesResponse? keyVaultProperties,

  /// Kind of the database
  /// Expected value is 'ReadWrite'.
  final String? kind,

  /// Resource location.
  final String? location,

  /// The name of the resource
  final String? name,

  /// The provisioned state of the resource.
  final String? provisioningState,

  /// The time the data should be kept before it stops being accessible to queries in TimeSpan.
  final String? softDeletePeriod,

  /// The statistics of the database.
  final DatabaseStatisticsResponse? statistics,

  /// The database suspension details. If the database is suspended, this object contains information related to the database's suspension state.
  final SuspensionDetailsResponse? suspensionDetails,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'hotCachePeriod': ?hotCachePeriod,
      'id': ?id,
      'isFollowed': ?isFollowed,
      'keyVaultProperties': ?keyVaultProperties?.toMap(),
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'softDeletePeriod': ?softDeletePeriod,
      'statistics': ?statistics?.toMap(),
      'suspensionDetails': ?suspensionDetails?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      hotCachePeriod: pulumi.decodeOptional(
        map['hotCachePeriod'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isFollowed: pulumi.decodeOptional(map['isFollowed'], pulumi.decodeBool),
      keyVaultProperties: pulumi.decodeNullableObject(
        map['keyVaultProperties'],
        KeyVaultPropertiesResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      softDeletePeriod: pulumi.decodeOptional(
        map['softDeletePeriod'],
        pulumi.decodeString,
      ),
      statistics: pulumi.decodeNullableObject(
        map['statistics'],
        DatabaseStatisticsResponse.fromMap,
      ),
      suspensionDetails: pulumi.decodeNullableObject(
        map['suspensionDetails'],
        SuspensionDetailsResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
