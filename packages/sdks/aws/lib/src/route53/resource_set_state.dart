// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_set_resource.dart';

/// Input properties used for looking up and filtering ResourceSet resources.
class const ResourceSetState({
  /// ARN of the resource set
  /// * `resources.#.component_id` - Unique identified for DNS Target Resources, use for readiness checks.
  final pulumi.Input<String?>? arn,

  /// Unique name describing the resource set.
  final pulumi.Input<String?>? resourceSetName,

  /// Type of the resources in the resource set.
  final pulumi.Input<String?>? resourceSetType,

  /// List of resources to add to this resource set. See below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<ResourceSetResource>?>? resources,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'resourceSetName': ?resourceSetName,
      'resourceSetType': ?resourceSetType,
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceSetResource>,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceSetResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      resourceSetName: pulumi.decodeOptionalInput(
        map['resourceSetName'],
        pulumi.decodeString,
      ),
      resourceSetType: pulumi.decodeOptionalInput(
        map['resourceSetType'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(value, ResourceSetResource.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
