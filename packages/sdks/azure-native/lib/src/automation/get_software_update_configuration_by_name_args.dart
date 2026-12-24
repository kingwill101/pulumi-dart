// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_get_software_update_configuration_by_name_args_doc}
/// Arguments for getSoftwareUpdateConfigurationByName.
/// {@endtemplate}
/// {@macro pulumi_automation_get_software_update_configuration_by_name_args_doc}
class const GetSoftwareUpdateConfigurationByNameArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the software update configuration to be created.
  required final pulumi.Input<String> softwareUpdateConfigurationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'resourceGroupName': resourceGroupName,
      'softwareUpdateConfigurationName': softwareUpdateConfigurationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      softwareUpdateConfigurationName: pulumi.decodeInput(
        map['softwareUpdateConfigurationName'],
        pulumi.decodeString,
      ),
    );
  }
}
