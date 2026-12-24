// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_set_resource_set.dart';
import 'resource_set_timeouts.dart';

/// Input properties used for looking up and filtering ResourceSet resources.
class const ResourceSetState({
  /// ARN of the Resource Set.
  final pulumi.Input<String?>? arn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Details about the resource set to be created or updated. See `resourceSet` Block below.
  final pulumi.Input<List<ResourceSetResourceSet>?>? resourceSets,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ResourceSetTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'region': ?region,
      'resourceSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceSetResourceSet>,
            List<Map<String, dynamic>>
          >(
            resourceSets,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceSetResourceSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceSets: pulumi.decodeOptionalInput(
        map['resourceSets'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceSetResourceSet.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ResourceSetTimeouts.fromMap,
      ),
    );
  }
}
