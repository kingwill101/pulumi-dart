// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_instance_group_instance_named_port.dart';

class const GetRegionInstanceGroupInstance({
  /// URL to the instance.
  required final pulumi.Input<String> instance,

  /// List of named ports in the group, as a list of resources, each containing:
  required final pulumi.Input<List<GetRegionInstanceGroupInstanceNamedPort>>
  namedPorts,

  /// String description of current state of the instance.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instance': instance,
      'namedPorts':
          pulumi.Input.mapInputValue<
            List<GetRegionInstanceGroupInstanceNamedPort>,
            List<Map<String, dynamic>>
          >(
            namedPorts,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionInstanceGroupInstanceNamedPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      namedPorts: pulumi.decodeInput(
        map['namedPorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupInstanceNamedPort.fromMap,
        ),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
