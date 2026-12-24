// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_sku.dart';

/// {@template pulumi_powerbi_workspace_collection_args_doc}
/// The set of arguments for WorkspaceCollection.
/// {@endtemplate}
/// {@macro pulumi_powerbi_workspace_collection_args_doc}
class const WorkspaceCollectionArgs({
  /// Azure location
  final pulumi.Input<String?>? location,

  /// Azure resource group
  required final pulumi.Input<String> resourceGroupName,
  final pulumi.Input<AzureSku?>? sku,
  final pulumi.Input<Map<String, String>?>? tags,

  /// Power BI Embedded Workspace Collection name
  final pulumi.Input<String?>? workspaceCollectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<AzureSku, Map<String, dynamic>>(
            sku,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'workspaceCollectionName': ?workspaceCollectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], AzureSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceCollectionName: pulumi.decodeOptionalInput(
        map['workspaceCollectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
