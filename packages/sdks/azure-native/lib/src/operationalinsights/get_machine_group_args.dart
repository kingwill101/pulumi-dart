// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_operationalinsights_get_machine_group_args_doc}
/// Arguments for getMachineGroup.
/// {@endtemplate}
/// {@macro pulumi_operationalinsights_get_machine_group_args_doc}
class const GetMachineGroupArgs({
  /// UTC date and time specifying the end time of an interval. When not specified the service uses DateTime.UtcNow
  final pulumi.Input<String?>? endTime,

  /// Machine Group resource name.
  required final pulumi.Input<String> machineGroupName,

  /// Resource group name within the specified subscriptionId.
  required final pulumi.Input<String> resourceGroupName,

  /// UTC date and time specifying the start time of an interval. When not specified the service uses DateTime.UtcNow - 10m
  final pulumi.Input<String?>? startTime,

  /// OMS workspace containing the resources of interest.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'machineGroupName': machineGroupName,
      'resourceGroupName': resourceGroupName,
      'startTime': ?startTime,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      machineGroupName: pulumi.decodeInput(
        map['machineGroupName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
