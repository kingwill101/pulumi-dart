// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getApiVersionSet.
class const GetApiVersionSetResult({
  final String? apiManagementName,

  /// The description of API Version Set.
  final String? description,

  /// The display name of this API Version Set.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? resourceGroupName,

  /// The name of the Header which should be read from Inbound Requests which defines the API Version.
  final String? versionHeaderName,

  /// The name of the Query String which should be read from Inbound Requests which defines the API Version.
  final String? versionQueryName,
  final String? versioningScheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': ?apiManagementName,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'versionHeaderName': ?versionHeaderName,
      'versionQueryName': ?versionQueryName,
      'versioningScheme': ?versioningScheme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeOptional(
        map['apiManagementName'],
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
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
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
