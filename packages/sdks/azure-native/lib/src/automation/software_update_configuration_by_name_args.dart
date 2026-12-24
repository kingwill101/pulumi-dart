// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_error_response.dart';
import 'software_update_configuration_tasks.dart';
import 'sucschedule_properties.dart';
import 'update_configuration.dart';

/// {@template pulumi_automation_software_update_configuration_by_name_args_doc}
/// The set of arguments for SoftwareUpdateConfigurationByName.
/// {@endtemplate}
/// {@macro pulumi_automation_software_update_configuration_by_name_args_doc}
class const SoftwareUpdateConfigurationByNameArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// Details of provisioning error
  final pulumi.Input<AutomationErrorResponse?>? error,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Schedule information for the Software update configuration
  required final pulumi.Input<SUCScheduleProperties> scheduleInfo,

  /// The name of the software update configuration to be created.
  final pulumi.Input<String?>? softwareUpdateConfigurationName,

  /// Tasks information for the Software update configuration.
  final pulumi.Input<SoftwareUpdateConfigurationTasks?>? tasks,

  /// update specific properties for the Software update configuration
  required final pulumi.Input<UpdateConfiguration> updateConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            AutomationErrorResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'scheduleInfo':
          pulumi.Input.mapInputValue<
            SUCScheduleProperties,
            Map<String, dynamic>
          >(scheduleInfo, (value) => value.toMap()),
      'softwareUpdateConfigurationName': ?softwareUpdateConfigurationName,
      'tasks':
          ?pulumi.Input.mapOptionalInputValue<
            SoftwareUpdateConfigurationTasks,
            Map<String, dynamic>
          >(tasks, (value) => value.toMap()),
      'updateConfiguration':
          pulumi.Input.mapInputValue<UpdateConfiguration, Map<String, dynamic>>(
            updateConfiguration,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        AutomationErrorResponse.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scheduleInfo: pulumi.decodeObjectInput(
        map['scheduleInfo'],
        SUCScheduleProperties.fromMap,
      ),
      softwareUpdateConfigurationName: pulumi.decodeOptionalInput(
        map['softwareUpdateConfigurationName'],
        pulumi.decodeString,
      ),
      tasks: pulumi.decodeOptionalObjectInput(
        map['tasks'],
        SoftwareUpdateConfigurationTasks.fromMap,
      ),
      updateConfiguration: pulumi.decodeObjectInput(
        map['updateConfiguration'],
        UpdateConfiguration.fromMap,
      ),
    );
  }
}
