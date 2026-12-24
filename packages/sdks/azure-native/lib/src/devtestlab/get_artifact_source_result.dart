// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getArtifactSource.
class const GetArtifactSourceResult({
  /// The folder containing Azure Resource Manager templates.
  final String? armTemplateFolderPath,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The artifact source's branch reference.
  final String? branchRef,

  /// The artifact source's creation date.
  final String? createdDate,

  /// The artifact source's display name.
  final String? displayName,

  /// The folder containing artifacts.
  final String? folderPath,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The provisioning status of the resource.
  final String? provisioningState,

  /// The security token to authenticate to the artifact source.
  final String? securityToken,

  /// The artifact source's type.
  final String? sourceType,

  /// Indicates if the artifact source is enabled (values: Enabled, Disabled).
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The unique immutable identifier of a resource (Guid).
  final String? uniqueIdentifier,

  /// The artifact source's URI.
  final String? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'armTemplateFolderPath': ?armTemplateFolderPath,
      'azureApiVersion': ?azureApiVersion,
      'branchRef': ?branchRef,
      'createdDate': ?createdDate,
      'displayName': ?displayName,
      'folderPath': ?folderPath,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'securityToken': ?securityToken,
      'sourceType': ?sourceType,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'uniqueIdentifier': ?uniqueIdentifier,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      armTemplateFolderPath: pulumi.decodeOptional(
        map['armTemplateFolderPath'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      branchRef: pulumi.decodeOptional(map['branchRef'], pulumi.decodeString),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      folderPath: pulumi.decodeOptional(map['folderPath'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      securityToken: pulumi.decodeOptional(
        map['securityToken'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeOptional(map['sourceType'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uniqueIdentifier: pulumi.decodeOptional(
        map['uniqueIdentifier'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeOptional(map['uri'], pulumi.decodeString),
    );
  }
}
