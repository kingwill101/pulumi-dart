// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkspaceApiVersionSet.
class const GetWorkspaceApiVersionSetResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Description of API Version Set.
  final String? description,

  /// Name of API Version Set
  final String? displayName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Name of HTTP header parameter that indicates the API Version if versioningScheme is set to `header`.
  final String? versionHeaderName,

  /// Name of query parameter that indicates the API Version if versioningScheme is set to `query`.
  final String? versionQueryName,

  /// An value that determines where the API Version identifier will be located in a HTTP request.
  final String? versioningScheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'type': ?type,
      'versionHeaderName': ?versionHeaderName,
      'versionQueryName': ?versionQueryName,
      'versioningScheme': ?versioningScheme,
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      versionHeaderName: pulumi.decodeOptional(
        map['versionHeaderName'],
        pulumi.decodeString,
      ),
      versionQueryName: pulumi.decodeOptional(
        map['versionQueryName'],
        pulumi.decodeString,
      ),
      versioningScheme: pulumi.decodeOptional(
        map['versioningScheme'],
        pulumi.decodeString,
      ),
    );
  }
}
