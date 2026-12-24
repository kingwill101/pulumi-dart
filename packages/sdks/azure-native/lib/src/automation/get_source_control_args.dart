// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_get_source_control_args_doc}
/// Arguments for getSourceControl.
/// {@endtemplate}
/// {@macro pulumi_automation_get_source_control_args_doc}
class const GetSourceControlArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of source control.
  required final pulumi.Input<String> sourceControlName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'resourceGroupName': resourceGroupName,
      'sourceControlName': sourceControlName,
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
      sourceControlName: pulumi.decodeInput(
        map['sourceControlName'],
        pulumi.decodeString,
      ),
    );
  }
}
