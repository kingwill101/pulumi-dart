// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Workspace resources.
class const WorkspaceState({
  /// The ID of the managed default Data Collection Endpoint created with the Azure Monitor Workspace.
  final pulumi.Input<String?>? defaultDataCollectionEndpointId,

  /// The ID of the managed default Data Collection Rule created with the Azure Monitor Workspace.
  final pulumi.Input<String?>? defaultDataCollectionRuleId,

  /// Specifies the Azure Region where the Azure Monitor Workspace should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name which should be used for this Azure Monitor Workspace. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Is public network access enabled? Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The query endpoint for the Azure Monitor Workspace.
  final pulumi.Input<String?>? queryEndpoint,

  /// Specifies the name of the Resource Group where the Azure Monitor Workspace should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags which should be assigned to the Azure Monitor Workspace.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultDataCollectionEndpointId': ?defaultDataCollectionEndpointId,
      'defaultDataCollectionRuleId': ?defaultDataCollectionRuleId,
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
      defaultDataCollectionEndpointId: pulumi.decodeOptionalInput(
        map['defaultDataCollectionEndpointId'],
        pulumi.decodeString,
      ),
      defaultDataCollectionRuleId: pulumi.decodeOptionalInput(
        map['defaultDataCollectionRuleId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      queryEndpoint: pulumi.decodeOptionalInput(
        map['queryEndpoint'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
