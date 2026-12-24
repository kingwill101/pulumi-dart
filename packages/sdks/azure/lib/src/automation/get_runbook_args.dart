// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_get_runbook_get_runbook_args_doc}
/// Arguments for getRunbook.
/// {@endtemplate}
/// {@macro pulumi_automation_get_runbook_get_runbook_args_doc}
class const GetRunbookArgs({
  /// The name of the Automation Account the runbook belongs to.
  required final pulumi.Input<String> automationAccountName,

  /// The name of the Automation Runbook.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Automation exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
