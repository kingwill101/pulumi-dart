// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_group_named_port.dart';

/// Result data returned by getInstanceGroup.
class const GetInstanceGroupResult({
  final String? deletionPolicy,

  /// Textual description of the instance group.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of instances in the group.
  final List<String>? instances,
  final String? name,

  /// List of named ports in the group.
  final List<GetInstanceGroupNamedPort>? namedPorts,

  /// The URL of the network the instance group is in.
  final String? network,
  final String? project,

  /// The URI of the resource.
  final String? selfLink,

  /// The number of instances in the group.
  final int? size,
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'id': ?id,
      'instances': ?instances,
      'name': ?name,
      'namedPorts': ?switch (namedPorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceGroupNamedPort,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'network': ?network,
      'project': ?project,
      'selfLink': ?selfLink,
      'size': ?size,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instances: pulumi.decodeOptional(
        map['instances'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namedPorts: pulumi.decodeOptional(
        map['namedPorts'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceGroupNamedPort.fromMap),
      ),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeInt),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
