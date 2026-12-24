// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment_group_label_response.dart';
import 'assignment_os_type_response.dart';

/// An assignment represents the group or groups of VM instances that the policy applies to. If an assignment is empty, it applies to all VM instances. Otherwise, the targeted VM instances must meet all the criteria specified. So if both labels and zones are specified, the policy applies to VM instances with those labels and in those zones.
class const AssignmentResponse({
  /// Targets instances matching at least one of these label sets. This allows an assignment to target disparate groups, for example "env=prod or env=staging".
  required final pulumi.Input<List<AssignmentGroupLabelResponse>> groupLabels,

  /// Targets VM instances whose name starts with one of these prefixes. Like labels, this is another way to group VM instances when targeting configs, for example prefix="prod-". Only supported for project-level policies.
  required final pulumi.Input<List<String>> instanceNamePrefixes,

  /// Targets any of the instances specified. Instances are specified by their URI in the form `zones/[ZONE]/instances/[INSTANCE_NAME]`. Instance targeting is uncommon and is supported to facilitate the management of changes by the instance or to target specific VM instances for development and testing. Only supported for project-level policies and must reference instances within this project.
  required final pulumi.Input<List<String>> instances,

  /// Targets VM instances matching at least one of the following OS types. VM instances must match all supplied criteria for a given OsType to be included.
  required final pulumi.Input<List<AssignmentOsTypeResponse>> osTypes,

  /// Targets instances in any of these zones. Leave empty to target instances in any zone. Zonal targeting is uncommon and is supported to facilitate the management of changes by zone.
  required final pulumi.Input<List<String>> zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupLabels':
          pulumi.Input.mapInputValue<
            List<AssignmentGroupLabelResponse>,
            List<Map<String, dynamic>>
          >(
            groupLabels,
            (value) =>
                pulumi.Input.encodeList<
                  AssignmentGroupLabelResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceNamePrefixes': instanceNamePrefixes,
      'instances': instances,
      'osTypes':
          pulumi.Input.mapInputValue<
            List<AssignmentOsTypeResponse>,
            List<Map<String, dynamic>>
          >(
            osTypes,
            (value) =>
                pulumi.Input.encodeList<
                  AssignmentOsTypeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zones': zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupLabels: pulumi.decodeInput(
        map['groupLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          AssignmentGroupLabelResponse.fromMap,
        ),
      ),
      instanceNamePrefixes: pulumi.decodeInput(
        map['instanceNamePrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instances: pulumi.decodeInput(
        map['instances'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      osTypes: pulumi.decodeInput(
        map['osTypes'],
        (value) =>
            pulumi.decodeObjectList(value, AssignmentOsTypeResponse.fromMap),
      ),
      zones: pulumi.decodeInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
