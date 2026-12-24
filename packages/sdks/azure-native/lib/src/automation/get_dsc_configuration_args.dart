// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_get_dsc_configuration_args_doc}
/// Arguments for getDscConfiguration.
/// {@endtemplate}
/// {@macro pulumi_automation_get_dsc_configuration_args_doc}
class const GetDscConfigurationArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// The configuration name.
  required final pulumi.Input<String> configurationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'configurationName': configurationName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      configurationName: pulumi.decodeInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
