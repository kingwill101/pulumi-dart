// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_get_power_shell72_module_args_doc}
/// Arguments for getPowerShell72Module.
/// {@endtemplate}
/// {@macro pulumi_automation_get_power_shell72_module_args_doc}
class const GetPowerShell72ModuleArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// The name of module.
  required final pulumi.Input<String> moduleName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'moduleName': moduleName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      moduleName: pulumi.decodeInput(map['moduleName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
