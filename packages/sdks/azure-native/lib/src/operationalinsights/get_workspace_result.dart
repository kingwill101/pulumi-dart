// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_response.dart';
import 'private_link_scoped_resource_response.dart';
import 'system_data_response.dart';
import 'workspace_capping_response.dart';
import 'workspace_features_response.dart';
import 'workspace_sku_response.dart';

/// Result data returned by getWorkspace.
class const GetWorkspaceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Workspace creation date.
  final String? createdDate,

  /// This is a read-only property. Represents the ID associated with the workspace.
  final String? customerId,

  /// The resource ID of the default Data Collection Rule to use for this workspace. Expected format is - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Insights/dataCollectionRules/{dcrName}.
  final String? defaultDataCollectionRuleResourceId,

  /// The etag of the workspace.
  final String? etag,

  /// Workspace features.
  final WorkspaceFeaturesResponse? features,

  /// Indicates whether customer managed storage is mandatory for query management.
  final bool? forceCmkForQuery,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The identity of the resource.
  final IdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// Workspace modification date.
  final String? modifiedDate,

  /// The name of the resource
  final String? name,

  /// List of linked private link scope resources.
  final List<PrivateLinkScopedResourceResponse>? privateLinkScopedResources,

  /// The provisioning state of the workspace.
  final String? provisioningState,

  /// The network access type for accessing Log Analytics ingestion.
  final String? publicNetworkAccessForIngestion,

  /// The network access type for accessing Log Analytics query.
  final String? publicNetworkAccessForQuery,

  /// The workspace data retention in days. Allowed values are per pricing plan. See pricing tiers documentation for details.
  final int? retentionInDays,

  /// The SKU of the workspace.
  final WorkspaceSkuResponse? sku,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The daily volume cap for ingestion.
  final WorkspaceCappingResponse? workspaceCapping,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdDate': ?createdDate,
      'customerId': ?customerId,
      'defaultDataCollectionRuleResourceId':
          ?defaultDataCollectionRuleResourceId,
      'etag': ?etag,
      'features': ?features?.toMap(),
      'forceCmkForQuery': ?forceCmkForQuery,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'modifiedDate': ?modifiedDate,
      'name': ?name,
      'privateLinkScopedResources': ?switch (privateLinkScopedResources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateLinkScopedResourceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'publicNetworkAccessForIngestion': ?publicNetworkAccessForIngestion,
      'publicNetworkAccessForQuery': ?publicNetworkAccessForQuery,
      'retentionInDays': ?retentionInDays,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'workspaceCapping': ?workspaceCapping?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      customerId: pulumi.decodeOptional(map['customerId'], pulumi.decodeString),
      defaultDataCollectionRuleResourceId: pulumi.decodeOptional(
        map['defaultDataCollectionRuleResourceId'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      features: pulumi.decodeNullableObject(
        map['features'],
        WorkspaceFeaturesResponse.fromMap,
      ),
      forceCmkForQuery: pulumi.decodeOptional(
        map['forceCmkForQuery'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      modifiedDate: pulumi.decodeOptional(
        map['modifiedDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateLinkScopedResources: pulumi.decodeOptional(
        map['privateLinkScopedResources'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateLinkScopedResourceResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccessForIngestion: pulumi.decodeOptional(
        map['publicNetworkAccessForIngestion'],
        pulumi.decodeString,
      ),
      publicNetworkAccessForQuery: pulumi.decodeOptional(
        map['publicNetworkAccessForQuery'],
        pulumi.decodeString,
      ),
      retentionInDays: pulumi.decodeOptional(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        WorkspaceSkuResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      workspaceCapping: pulumi.decodeNullableObject(
        map['workspaceCapping'],
        WorkspaceCappingResponse.fromMap,
      ),
    );
  }
}
