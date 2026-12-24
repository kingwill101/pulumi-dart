// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity.dart';
import 'workspace_capping.dart';
import 'workspace_features.dart';
import 'workspace_sku.dart';

/// {@template pulumi_operationalinsights_workspace_args_doc}
/// The set of arguments for Workspace.
/// {@endtemplate}
/// {@macro pulumi_operationalinsights_workspace_args_doc}
class const WorkspaceArgs({
  /// The resource ID of the default Data Collection Rule to use for this workspace. Expected format is - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Insights/dataCollectionRules/{dcrName}.
  final pulumi.Input<String?>? defaultDataCollectionRuleResourceId,

  /// Workspace features.
  final pulumi.Input<WorkspaceFeatures?>? features,

  /// Indicates whether customer managed storage is mandatory for query management.
  final pulumi.Input<bool?>? forceCmkForQuery,

  /// The identity of the resource.
  final pulumi.Input<Identity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The network access type for accessing Log Analytics ingestion.
  final pulumi.Input<dynamic>? publicNetworkAccessForIngestion,

  /// The network access type for accessing Log Analytics query.
  final pulumi.Input<dynamic>? publicNetworkAccessForQuery,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The workspace data retention in days. Allowed values are per pricing plan. See pricing tiers documentation for details.
  final pulumi.Input<int?>? retentionInDays,

  /// The SKU of the workspace.
  final pulumi.Input<WorkspaceSku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The daily volume cap for ingestion.
  final pulumi.Input<WorkspaceCapping?>? workspaceCapping,

  /// The name of the workspace.
  final pulumi.Input<String?>? workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultDataCollectionRuleResourceId':
          ?defaultDataCollectionRuleResourceId,
      'features':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceFeatures,
            Map<String, dynamic>
          >(features, (value) => value.toMap()),
      'forceCmkForQuery': ?forceCmkForQuery,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'publicNetworkAccessForIngestion': ?publicNetworkAccessForIngestion,
      'publicNetworkAccessForQuery': ?publicNetworkAccessForQuery,
      'resourceGroupName': resourceGroupName,
      'retentionInDays': ?retentionInDays,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
      'workspaceCapping':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCapping,
            Map<String, dynamic>
          >(workspaceCapping, (value) => value.toMap()),
      'workspaceName': ?workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultDataCollectionRuleResourceId: pulumi.decodeOptionalInput(
        map['defaultDataCollectionRuleResourceId'],
        pulumi.decodeString,
      ),
      features: pulumi.decodeOptionalObjectInput(
        map['features'],
        WorkspaceFeatures.fromMap,
      ),
      forceCmkForQuery: pulumi.decodeOptionalInput(
        map['forceCmkForQuery'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      publicNetworkAccessForIngestion: pulumi.decodeOptionalInput(
        map['publicNetworkAccessForIngestion'],
        (value) => value,
      ),
      publicNetworkAccessForQuery: pulumi.decodeOptionalInput(
        map['publicNetworkAccessForQuery'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retentionInDays: pulumi.decodeOptionalInput(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], WorkspaceSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceCapping: pulumi.decodeOptionalObjectInput(
        map['workspaceCapping'],
        WorkspaceCapping.fromMap,
      ),
      workspaceName: pulumi.decodeOptionalInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
