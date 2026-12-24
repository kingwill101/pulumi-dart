// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_statistics_response.dart';
import 'system_data_response.dart';

/// Result data returned by getReadOnlyFollowingDatabase.
class const GetReadOnlyFollowingDatabaseResult({
  /// The name of the attached database configuration cluster
  final String? attachedDatabaseConfigurationName,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The time the data should be kept in cache for fast queries in TimeSpan.
  final String? hotCachePeriod,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Kind of the database
  /// Expected value is 'ReadOnlyFollowing'.
  final String? kind,

  /// The name of the leader cluster
  final String? leaderClusterResourceId,

  /// Resource location.
  final String? location,

  /// The name of the resource
  final String? name,

  /// The principals modification kind of the database
  final String? principalsModificationKind,

  /// The provisioned state of the resource.
  final String? provisioningState,

  /// The time the data should be kept before it stops being accessible to queries in TimeSpan.
  final String? softDeletePeriod,

  /// The statistics of the database.
  final DatabaseStatisticsResponse? statistics,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedDatabaseConfigurationName': ?attachedDatabaseConfigurationName,
      'azureApiVersion': ?azureApiVersion,
      'hotCachePeriod': ?hotCachePeriod,
      'id': ?id,
      'kind': ?kind,
      'leaderClusterResourceId': ?leaderClusterResourceId,
      'location': ?location,
      'name': ?name,
      'principalsModificationKind': ?principalsModificationKind,
      'provisioningState': ?provisioningState,
      'softDeletePeriod': ?softDeletePeriod,
      'statistics': ?statistics?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedDatabaseConfigurationName: pulumi.decodeOptional(
        map['attachedDatabaseConfigurationName'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      hotCachePeriod: pulumi.decodeOptional(
        map['hotCachePeriod'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      leaderClusterResourceId: pulumi.decodeOptional(
        map['leaderClusterResourceId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      principalsModificationKind: pulumi.decodeOptional(
        map['principalsModificationKind'],
        pulumi.decodeString,
      ),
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
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
