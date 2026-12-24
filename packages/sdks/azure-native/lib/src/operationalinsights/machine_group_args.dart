// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'machine_reference_with_hints.dart';

/// {@template pulumi_operationalinsights_machine_group_args_doc}
/// The set of arguments for MachineGroup.
/// {@endtemplate}
/// {@macro pulumi_operationalinsights_machine_group_args_doc}
class const MachineGroupArgs({
  /// Count of machines in this group. The value of count may be bigger than the number of machines in case of the group has been truncated due to exceeding the max number of machines a group can handle.
  final pulumi.Input<int?>? count,

  /// User defined name for the group
  required final pulumi.Input<String> displayName,

  /// Type of the machine group
  final pulumi.Input<dynamic>? groupType,

  /// Additional resource type qualifier.
  /// Expected value is 'machineGroup'.
  required final pulumi.Input<String> kind,

  /// Machine Group resource name.
  final pulumi.Input<String?>? machineGroupName,

  /// References of the machines in this group. The hints within each reference do not represent the current value of the corresponding fields. They are a snapshot created during the last time the machine group was updated.
  final pulumi.Input<List<MachineReferenceWithHints>?>? machines,

  /// Resource group name within the specified subscriptionId.
  required final pulumi.Input<String> resourceGroupName,

  /// OMS workspace containing the resources of interest.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'displayName': displayName,
      'groupType': ?groupType,
      'kind': kind,
      'machineGroupName': ?machineGroupName,
      'machines':
          ?pulumi.Input.mapOptionalInputValue<
            List<MachineReferenceWithHints>,
            List<Map<String, dynamic>>
          >(
            machines,
            (value) =>
                pulumi.Input.encodeList<
                  MachineReferenceWithHints,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      groupType: pulumi.decodeOptionalInput(map['groupType'], (value) => value),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      machineGroupName: pulumi.decodeOptionalInput(
        map['machineGroupName'],
        pulumi.decodeString,
      ),
      machines: pulumi.decodeOptionalInput(
        map['machines'],
        (value) =>
            pulumi.decodeObjectList(value, MachineReferenceWithHints.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
