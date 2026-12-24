// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getApiTagDescription.
class const GetApiTagDescriptionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Description of the Tag.
  final String? description,

  /// Tag name.
  final String? displayName,

  /// Description of the external resources describing the tag.
  final String? externalDocsDescription,

  /// Absolute URL of external resources describing the tag.
  final String? externalDocsUrl,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Identifier of the tag in the form of /tags/{tagId}
  final String? tagId,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'externalDocsDescription': ?externalDocsDescription,
      'externalDocsUrl': ?externalDocsUrl,
      'id': ?id,
      'name': ?name,
      'tagId': ?tagId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      externalDocsDescription: pulumi.decodeOptional(
        map['externalDocsDescription'],
        pulumi.decodeString,
      ),
      externalDocsUrl: pulumi.decodeOptional(
        map['externalDocsUrl'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      tagId: pulumi.decodeOptional(map['tagId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
