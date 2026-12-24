// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkspace.
class const GetWorkspaceResult({
  /// The ID of the managed default Data Collection Endpoint created with the Azure Monitor Workspace.
  final String? defaultDataCollectionEndpointId,

  /// The ID of the managed default Data Collection Rule created with the Azure Monitor Workspace.
  final String? defaultDataCollectionRuleId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Workspace is located.
  final String? location,
  final String? name,

  /// Whether network access from public internet to the Workspace are allowed.
  final bool? publicNetworkAccessEnabled,

  /// The query endpoint for the Azure Monitor Workspace.
  final String? queryEndpoint,
  final String? resourceGroupName,

  /// A mapping of tags that are assigned to the Workspace.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultDataCollectionEndpointId': ?defaultDataCollectionEndpointId,
      'defaultDataCollectionRuleId': ?defaultDataCollectionRuleId,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'queryEndpoint': ?queryEndpoint,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultDataCollectionEndpointId: pulumi.decodeOptional(
        map['defaultDataCollectionEndpointId'],
        pulumi.decodeString,
      ),
      defaultDataCollectionRuleId: pulumi.decodeOptional(
        map['defaultDataCollectionRuleId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publicNetworkAccessEnabled: pulumi.decodeOptional(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      queryEndpoint: pulumi.decodeOptional(
        map['queryEndpoint'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
