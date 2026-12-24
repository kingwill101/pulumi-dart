// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_policies_assignment_group_label.dart';
import 'guest_policies_assignment_os_type.dart';

class const GuestPoliciesAssignment({
  /// Targets instances matching at least one of these label sets. This allows an assignment to target disparate groups,
  /// for example "env=prod or env=staging".
  /// Structure is documented below.
  final pulumi.Input<List<GuestPoliciesAssignmentGroupLabel>?>? groupLabels,

  /// Targets VM instances whose name starts with one of these prefixes.
  /// Like labels, this is another way to group VM instances when targeting configs,
  /// for example prefix="prod-".
  /// Only supported for project-level policies.
  final pulumi.Input<List<String>?>? instanceNamePrefixes,

  /// Targets any of the instances specified. Instances are specified by their URI in the form
  /// zones/[ZONE]/instances/[INSTANCE_NAME].
  /// Instance targeting is uncommon and is supported to facilitate the management of changes
  /// by the instance or to target specific VM instances for development and testing.
  /// Only supported for project-level policies and must reference instances within this project.
  final pulumi.Input<List<String>?>? instances,

  /// Targets VM instances matching at least one of the following OS types.
  /// VM instances must match all supplied criteria for a given OsType to be included.
  /// Structure is documented below.
  final pulumi.Input<List<GuestPoliciesAssignmentOsType>?>? osTypes,

  /// Targets instances in any of these zones. Leave empty to target instances in any zone.
  /// Zonal targeting is uncommon and is supported to facilitate the management of changes by zone.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<GuestPoliciesAssignmentGroupLabel>,
            List<Map<String, dynamic>>
          >(
            groupLabels,
            (value) =>
                pulumi.Input.encodeList<
                  GuestPoliciesAssignmentGroupLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceNamePrefixes': ?instanceNamePrefixes,
      'instances': ?instances,
      'osTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<GuestPoliciesAssignmentOsType>,
            List<Map<String, dynamic>>
          >(
            osTypes,
            (value) =>
                pulumi.Input.encodeList<
                  GuestPoliciesAssignmentOsType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupLabels: pulumi.decodeOptionalInput(
        map['groupLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          GuestPoliciesAssignmentGroupLabel.fromMap,
        ),
      ),
      instanceNamePrefixes: pulumi.decodeOptionalInput(
        map['instanceNamePrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instances: pulumi.decodeOptionalInput(
        map['instances'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      osTypes: pulumi.decodeOptionalInput(
        map['osTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          GuestPoliciesAssignmentOsType.fromMap,
        ),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
