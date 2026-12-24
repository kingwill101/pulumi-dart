// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_set_resource.dart';

/// {@template pulumi_route53_recovery_readiness_resource_set_resource_set_args_doc}
/// The set of arguments for ResourceSet.
/// {@endtemplate}
/// {@macro pulumi_route53_recovery_readiness_resource_set_resource_set_args_doc}
class const ResourceSetArgs({
  /// Unique name describing the resource set.
  required final pulumi.Input<String> resourceSetName,

  /// Type of the resources in the resource set.
  required final pulumi.Input<String> resourceSetType,

  /// List of resources to add to this resource set. See below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<List<ResourceSetResource>> resources,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceSetName': resourceSetName,
      'resourceSetType': resourceSetType,
      'resources':
          pulumi.Input.mapInputValue<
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceSetName: pulumi.decodeInput(
        map['resourceSetName'],
        pulumi.decodeString,
      ),
      resourceSetType: pulumi.decodeInput(
        map['resourceSetType'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(value, ResourceSetResource.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
