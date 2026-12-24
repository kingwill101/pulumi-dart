// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering JobSchedule resources.
class const JobScheduleState({
  /// The name of the Automation Account in which the Job Schedule is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? automationAccountName,

  /// The UUID identifying the Automation Job Schedule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? jobScheduleId,

  /// A map of key/value pairs corresponding to the arguments that can be passed to the Runbook. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The parameter keys/names must strictly be in lowercase, even if this is not the case in the runbook. This is due to a limitation in Azure Automation where the parameter names are normalized. The values specified don't have this limitation.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The name of the resource group in which the Job Schedule is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The Resource Manager ID of the Automation Job Schedule.
  final pulumi.Input<String?>? resourceManagerId,

  /// Name of a Hybrid Worker Group the Runbook will be executed on. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? runOn,

  /// The name of a Runbook to link to a Schedule. It needs to be in the same Automation Account as the Schedule and Job Schedule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? runbookName,

  /// The name of the Schedule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? scheduleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': ?automationAccountName,
      'jobScheduleId': ?jobScheduleId,
      'parameters': ?parameters,
      'resourceGroupName': ?resourceGroupName,
      'resourceManagerId': ?resourceManagerId,
      'runOn': ?runOn,
      'runbookName': ?runbookName,
      'scheduleName': ?scheduleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeOptionalInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      jobScheduleId: pulumi.decodeOptionalInput(
        map['jobScheduleId'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceManagerId: pulumi.decodeOptionalInput(
        map['resourceManagerId'],
        pulumi.decodeString,
      ),
      runOn: pulumi.decodeOptionalInput(map['runOn'], pulumi.decodeString),
      runbookName: pulumi.decodeOptionalInput(
        map['runbookName'],
        pulumi.decodeString,
      ),
      scheduleName: pulumi.decodeOptionalInput(
        map['scheduleName'],
        pulumi.decodeString,
      ),
    );
  }
}
