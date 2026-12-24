// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_instance_group_instance.dart';

/// Result data returned by getRegionInstanceGroup.
class const GetRegionInstanceGroupResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of instances in the group, as a list of resources, each containing:
  final List<GetRegionInstanceGroupInstance>? instances,

  /// String port name
  final String? name,
  final String? project,
  final String? region,
  final String? selfLink,

  /// The number of instances in the group.
  final int? size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'instances': ?switch (instances) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceGroupInstance,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'project': ?project,
      'region': ?region,
      'selfLink': ?selfLink,
      'size': ?size,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instances: pulumi.decodeOptional(
        map['instances'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupInstance.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeInt),
    );
  }
}
