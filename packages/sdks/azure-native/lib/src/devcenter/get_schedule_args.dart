// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_get_schedule_args_doc}
/// Arguments for getSchedule.
/// {@endtemplate}
/// {@macro pulumi_devcenter_get_schedule_args_doc}
class const GetScheduleArgs({
  /// Name of the pool.
  required final pulumi.Input<String> poolName,

  /// The name of the project.
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the schedule that uniquely identifies it.
  required final pulumi.Input<String> scheduleName,

  /// The maximum number of resources to return from the operation. Example: '$top=10'.
  final pulumi.Input<int?>? top,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'poolName': poolName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
      'scheduleName': scheduleName,
      'top': ?top,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scheduleName: pulumi.decodeInput(
        map['scheduleName'],
        pulumi.decodeString,
      ),
      top: pulumi.decodeOptionalInput(map['top'], pulumi.decodeInt),
    );
  }
}
