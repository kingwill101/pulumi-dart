// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_groups_instance_group_named_port.dart';

class const GetInstanceGroupsInstanceGroup({
  /// Whether Terraform will be prevented from destroying the instance. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'terraform apply' would delete the instance,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  required final pulumi.Input<String> deletionPolicy,

  /// Textual description of the instance group.
  required final pulumi.Input<String> description,

  /// The name of the instance group.
  required final pulumi.Input<String> name,

  /// List of named ports in the group, as a list of objects, each with the following attributes:
  required final pulumi.Input<List<GetInstanceGroupsInstanceGroupNamedPort>>
  namedPorts,

  /// The URL of the network the instance group is in.
  required final pulumi.Input<String> network,

  /// The ID of the project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  required final pulumi.Input<String> project,

  /// The URI of the resource.
  required final pulumi.Input<String> selfLink,

  /// The number of instances in the group.
  required final pulumi.Input<int> size,

  /// The zone of the instance groups. If
  /// it is not provided, the provider zone is used.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': deletionPolicy,
      'description': description,
      'name': name,
      'namedPorts':
          pulumi.Input.mapInputValue<
            List<GetInstanceGroupsInstanceGroupNamedPort>,
            List<Map<String, dynamic>>
          >(
            namedPorts,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceGroupsInstanceGroupNamedPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'network': network,
      'project': project,
      'selfLink': selfLink,
      'size': size,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namedPorts: pulumi.decodeInput(
        map['namedPorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceGroupsInstanceGroupNamedPort.fromMap,
        ),
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
