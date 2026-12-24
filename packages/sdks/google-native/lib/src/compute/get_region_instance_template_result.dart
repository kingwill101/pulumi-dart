// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_properties_response.dart';
import 'source_instance_params_response.dart';

/// Result data returned by getRegionInstanceTemplate.
class const GetRegionInstanceTemplateResult({
  /// The creation timestamp for this instance template in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this resource. Provide this property when you create the resource.
  final String? description,

  /// The resource type, which is always compute#instanceTemplate for instance templates.
  final String? kind,

  /// Name of the resource; provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// The instance properties for this instance template.
  final InstancePropertiesResponse? properties,

  /// URL of the region where the instance template resides. Only applicable for regional resources.
  final String? region,

  /// The URL for this instance template. The server defines this URL.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// The source instance used to create the template. You can provide this as a partial or full URL to the resource. For example, the following are valid values: - https://www.googleapis.com/compute/v1/projects/project/zones/zone /instances/instance - projects/project/zones/zone/instances/instance
  final String? sourceInstance,

  /// The source instance params to use to create this instance template.
  final SourceInstanceParamsResponse? sourceInstanceParams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'kind': ?kind,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'region': ?region,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'sourceInstance': ?sourceInstance,
      'sourceInstanceParams': ?sourceInstanceParams?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        InstancePropertiesResponse.fromMap,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      sourceInstance: pulumi.decodeOptional(
        map['sourceInstance'],
        pulumi.decodeString,
      ),
      sourceInstanceParams: pulumi.decodeNullableObject(
        map['sourceInstanceParams'],
        SourceInstanceParamsResponse.fromMap,
      ),
    );
  }
}
