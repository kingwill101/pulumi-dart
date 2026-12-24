// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_response.dart';

/// Result data returned by getWorkspace.
class const GetWorkspaceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The creation time for this workspace resource.
  final String? creationTime,

  /// The resource ID.
  final String? id,

  /// The key vault identifier used for encrypted workspaces.
  final String? keyVaultIdentifierId,

  /// The location of the resource. This cannot be changed after the resource is created.
  final String? location,

  /// The name of the resource.
  final String? name,

  /// The email id of the owner for this workspace.
  final String? ownerEmail,

  /// The sku of the workspace.
  final SkuResponse? sku,

  /// The regional endpoint for the machine learning studio service which hosts this workspace.
  final String? studioEndpoint,

  /// The tags of the resource.
  final Map<String, String>? tags,

  /// The type of the resource.
  final String? type,

  /// The fully qualified arm id of the storage account associated with this workspace.
  final String? userStorageAccountId,

  /// The immutable id associated with this workspace.
  final String? workspaceId,

  /// The current state of workspace resource.
  final String? workspaceState,

  /// The type of this workspace.
  final String? workspaceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'creationTime': ?creationTime,
      'id': ?id,
      'keyVaultIdentifierId': ?keyVaultIdentifierId,
      'location': ?location,
      'name': ?name,
      'ownerEmail': ?ownerEmail,
      'sku': ?sku?.toMap(),
      'studioEndpoint': ?studioEndpoint,
      'tags': ?tags,
      'type': ?type,
      'userStorageAccountId': ?userStorageAccountId,
      'workspaceId': ?workspaceId,
      'workspaceState': ?workspaceState,
      'workspaceType': ?workspaceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyVaultIdentifierId: pulumi.decodeOptional(
        map['keyVaultIdentifierId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ownerEmail: pulumi.decodeOptional(map['ownerEmail'], pulumi.decodeString),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      studioEndpoint: pulumi.decodeOptional(
        map['studioEndpoint'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userStorageAccountId: pulumi.decodeOptional(
        map['userStorageAccountId'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeOptional(
        map['workspaceId'],
        pulumi.decodeString,
      ),
      workspaceState: pulumi.decodeOptional(
        map['workspaceState'],
        pulumi.decodeString,
      ),
      workspaceType: pulumi.decodeOptional(
        map['workspaceType'],
        pulumi.decodeString,
      ),
    );
  }
}
