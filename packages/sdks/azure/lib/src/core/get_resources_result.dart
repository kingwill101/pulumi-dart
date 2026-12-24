// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resources_resource.dart';

/// Result data returned by getResources.
class const GetResourcesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The name of this Resource.
  final String? name,
  final Map<String, String>? requiredTags,

  /// The name of the Resource Group in which this Resource exists.
  final String? resourceGroupName,

  /// One or more `resource` blocks as defined below.
  final List<GetResourcesResource>? resources,

  /// The type of this Resource. (e.g. `Microsoft.Network/virtualNetworks`).
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'requiredTags': ?requiredTags,
      'resourceGroupName': ?resourceGroupName,
      'resources': ?switch (resources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetResourcesResource, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      requiredTags: pulumi.decodeOptional(
        map['requiredTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeOptional(
        map['resources'],
        (value) => pulumi.decodeObjectList(value, GetResourcesResource.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
