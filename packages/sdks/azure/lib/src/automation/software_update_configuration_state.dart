// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'software_update_configuration_linux.dart';
import 'software_update_configuration_post_task.dart';
import 'software_update_configuration_pre_task.dart';
import 'software_update_configuration_schedule.dart';
import 'software_update_configuration_target.dart';
import 'software_update_configuration_windows.dart';

/// Input properties used for looking up and filtering SoftwareUpdateConfiguration resources.
class const SoftwareUpdateConfigurationState({
  /// The ID of Automation Account to manage this Source Control. Changing this forces a new Automation Source Control to be created.
  final pulumi.Input<String?>? automationAccountId,

  /// Maximum time allowed for the software update configuration run. using format `PT[n]H[n]M[n]S` as per ISO8601. Defaults to `PT2H`.
  final pulumi.Input<String?>? duration,

  /// The Error code when failed.
  final pulumi.Input<String?>? errorCode,

  /// The Error message indicating why the operation failed.
  final pulumi.Input<String?>? errorMessage,

  /// A `linux` block as defined below.
  final pulumi.Input<SoftwareUpdateConfigurationLinux?>? linux,

  /// The name which should be used for this Automation. Changing this forces a new Automation to be created.
  final pulumi.Input<String?>? name,

  /// Specifies a list of names of non-Azure machines for the software update configuration.
  final pulumi.Input<List<String>?>? nonAzureComputerNames,

  /// A `postTask` blocks as defined below.
  final pulumi.Input<SoftwareUpdateConfigurationPostTask?>? postTask,

  /// A `preTask` blocks as defined below.
  final pulumi.Input<SoftwareUpdateConfigurationPreTask?>? preTask,

  /// A `schedule` blocks as defined below.
  final pulumi.Input<SoftwareUpdateConfigurationSchedule?>? schedule,

  /// A `target` blocks as defined below.
  final pulumi.Input<SoftwareUpdateConfigurationTarget?>? target,

  /// Specifies a list of Azure Resource IDs of azure virtual machines.
  final pulumi.Input<List<String>?>? virtualMachineIds,

  /// A `windows` block as defined below.
  ///
  /// &gt; **Note:** One of `linux` or `windows` must be specified.
  final pulumi.Input<SoftwareUpdateConfigurationWindows?>? windows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountId': ?automationAccountId,
      'duration': ?duration,
      'errorCode': ?errorCode,
      'errorMessage': ?errorMessage,
      'linux':
          ?pulumi.Input.mapOptionalInputValue<
            SoftwareUpdateConfigurationLinux,
            Map<String, dynamic>
          >(linux, (value) => value.toMap()),
      'name': ?name,
      'nonAzureComputerNames': ?nonAzureComputerNames,
      'postTask':
          ?pulumi.Input.mapOptionalInputValue<
            SoftwareUpdateConfigurationPostTask,
            Map<String, dynamic>
          >(postTask, (value) => value.toMap()),
      'preTask':
          ?pulumi.Input.mapOptionalInputValue<
            SoftwareUpdateConfigurationPreTask,
            Map<String, dynamic>
          >(preTask, (value) => value.toMap()),
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            SoftwareUpdateConfigurationSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            SoftwareUpdateConfigurationTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
      'virtualMachineIds': ?virtualMachineIds,
      'windows':
          ?pulumi.Input.mapOptionalInputValue<
            SoftwareUpdateConfigurationWindows,
            Map<String, dynamic>
          >(windows, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountId: pulumi.decodeOptionalInput(
        map['automationAccountId'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      errorCode: pulumi.decodeOptionalInput(
        map['errorCode'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      linux: pulumi.decodeOptionalObjectInput(
        map['linux'],
        SoftwareUpdateConfigurationLinux.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nonAzureComputerNames: pulumi.decodeOptionalInput(
        map['nonAzureComputerNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      postTask: pulumi.decodeOptionalObjectInput(
        map['postTask'],
        SoftwareUpdateConfigurationPostTask.fromMap,
      ),
      preTask: pulumi.decodeOptionalObjectInput(
        map['preTask'],
        SoftwareUpdateConfigurationPreTask.fromMap,
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        SoftwareUpdateConfigurationSchedule.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        SoftwareUpdateConfigurationTarget.fromMap,
      ),
      virtualMachineIds: pulumi.decodeOptionalInput(
        map['virtualMachineIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      windows: pulumi.decodeOptionalObjectInput(
        map['windows'],
        SoftwareUpdateConfigurationWindows.fromMap,
      ),
    );
  }
}
