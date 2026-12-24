// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'change_feed_response.dart';
import 'cors_rules_response.dart';
import 'delete_retention_policy_response.dart';
import 'last_access_time_tracking_policy_response.dart';
import 'restore_policy_properties_response.dart';
import 'sku_response.dart';

/// Result data returned by getBlobServiceProperties.
class const GetBlobServicePropertiesResult({
  /// Deprecated in favor of isVersioningEnabled property.
  final bool? automaticSnapshotPolicyEnabled,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The blob service properties for change feed events.
  final ChangeFeedResponse? changeFeed,

  /// The blob service properties for container soft delete.
  final DeleteRetentionPolicyResponse? containerDeleteRetentionPolicy,

  /// Specifies CORS rules for the Blob service. You can include up to five CorsRule elements in the request. If no CorsRule elements are included in the request body, all CORS rules will be deleted, and CORS will be disabled for the Blob service.
  final CorsRulesResponse? cors,

  /// DefaultServiceVersion indicates the default version to use for requests to the Blob service if an incoming request’s version is not specified. Possible values include version 2008-10-27 and all more recent versions.
  final String? defaultServiceVersion,

  /// The blob service properties for blob soft delete.
  final DeleteRetentionPolicyResponse? deleteRetentionPolicy,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Versioning is enabled if set to true.
  final bool? isVersioningEnabled,

  /// The blob service property to configure last access time based tracking policy.
  final LastAccessTimeTrackingPolicyResponse? lastAccessTimeTrackingPolicy,

  /// The name of the resource
  final String? name,

  /// The blob service properties for blob restore policy.
  final RestorePolicyPropertiesResponse? restorePolicy,

  /// Sku name and tier.
  final SkuResponse? sku,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticSnapshotPolicyEnabled': ?automaticSnapshotPolicyEnabled,
      'azureApiVersion': ?azureApiVersion,
      'changeFeed': ?changeFeed?.toMap(),
      'containerDeleteRetentionPolicy': ?containerDeleteRetentionPolicy
          ?.toMap(),
      'cors': ?cors?.toMap(),
      'defaultServiceVersion': ?defaultServiceVersion,
      'deleteRetentionPolicy': ?deleteRetentionPolicy?.toMap(),
      'id': ?id,
      'isVersioningEnabled': ?isVersioningEnabled,
      'lastAccessTimeTrackingPolicy': ?lastAccessTimeTrackingPolicy?.toMap(),
      'name': ?name,
      'restorePolicy': ?restorePolicy?.toMap(),
      'sku': ?sku?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticSnapshotPolicyEnabled: pulumi.decodeOptional(
        map['automaticSnapshotPolicyEnabled'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      changeFeed: pulumi.decodeNullableObject(
        map['changeFeed'],
        ChangeFeedResponse.fromMap,
      ),
      containerDeleteRetentionPolicy: pulumi.decodeNullableObject(
        map['containerDeleteRetentionPolicy'],
        DeleteRetentionPolicyResponse.fromMap,
      ),
      cors: pulumi.decodeNullableObject(map['cors'], CorsRulesResponse.fromMap),
      defaultServiceVersion: pulumi.decodeOptional(
        map['defaultServiceVersion'],
        pulumi.decodeString,
      ),
      deleteRetentionPolicy: pulumi.decodeNullableObject(
        map['deleteRetentionPolicy'],
        DeleteRetentionPolicyResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isVersioningEnabled: pulumi.decodeOptional(
        map['isVersioningEnabled'],
        pulumi.decodeBool,
      ),
      lastAccessTimeTrackingPolicy: pulumi.decodeNullableObject(
        map['lastAccessTimeTrackingPolicy'],
        LastAccessTimeTrackingPolicyResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      restorePolicy: pulumi.decodeNullableObject(
        map['restorePolicy'],
        RestorePolicyPropertiesResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
