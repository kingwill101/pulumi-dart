// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku.dart';

/// {@template pulumi_machinelearning_workspace_args_doc}
/// The set of arguments for Workspace.
/// {@endtemplate}
/// {@macro pulumi_machinelearning_workspace_args_doc}
class const WorkspaceArgs({
  /// The key vault identifier used for encrypted workspaces.
  final pulumi.Input<String?>? keyVaultIdentifierId,

  /// The location of the resource. This cannot be changed after the resource is created.
  final pulumi.Input<String?>? location,

  /// The email id of the owner for this workspace.
  required final pulumi.Input<String> ownerEmail,

  /// The name of the resource group to which the machine learning workspace belongs.
  required final pulumi.Input<String> resourceGroupName,

  /// The sku of the workspace.
  final pulumi.Input<Sku?>? sku,

  /// The tags of the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The fully qualified arm id of the storage account associated with this workspace.
  required final pulumi.Input<String> userStorageAccountId,

  /// The name of the machine learning workspace.
  final pulumi.Input<String?>? workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultIdentifierId': ?keyVaultIdentifierId,
      'location': ?location,
      'ownerEmail': ownerEmail,
      'resourceGroupName': resourceGroupName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'userStorageAccountId': userStorageAccountId,
      'workspaceName': ?workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultIdentifierId: pulumi.decodeOptionalInput(
        map['keyVaultIdentifierId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      ownerEmail: pulumi.decodeInput(map['ownerEmail'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userStorageAccountId: pulumi.decodeInput(
        map['userStorageAccountId'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeOptionalInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
