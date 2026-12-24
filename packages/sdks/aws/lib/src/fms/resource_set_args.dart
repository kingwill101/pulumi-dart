// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_set_resource_set.dart';
import 'resource_set_timeouts.dart';

/// {@template pulumi_fms_resource_set_resource_set_args_doc}
/// The set of arguments for ResourceSet.
/// {@endtemplate}
/// {@macro pulumi_fms_resource_set_resource_set_args_doc}
class const ResourceSetArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Details about the resource set to be created or updated. See `resourceSet` Block below.
  final pulumi.Input<List<ResourceSetResourceSet>?>? resourceSets,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<ResourceSetTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ResourceSetTimeouts.fromMap,
      ),
    );
  }
}
