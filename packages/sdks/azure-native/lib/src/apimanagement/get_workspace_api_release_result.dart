// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkspaceApiRelease.
class const GetWorkspaceApiReleaseResult({
  /// Identifier of the API the release belongs to.
  final String? apiId,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The time the API was released. The date conforms to the following format: yyyy-MM-ddTHH:mm:ssZ as specified by the ISO 8601 standard.
  final String? createdDateTime,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Release Notes
  final String? notes,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The time the API release was updated.
  final String? updatedDateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': ?apiId,
      'azureApiVersion': ?azureApiVersion,
      'createdDateTime': ?createdDateTime,
      'id': ?id,
      'name': ?name,
      'notes': ?notes,
      'type': ?type,
      'updatedDateTime': ?updatedDateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeOptional(map['apiId'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdDateTime: pulumi.decodeOptional(
        map['createdDateTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notes: pulumi.decodeOptional(map['notes'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedDateTime: pulumi.decodeOptional(
        map['updatedDateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
