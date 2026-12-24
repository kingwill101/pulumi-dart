// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_list_automation_account_deleted_runbooks_args_doc}
/// Arguments for listAutomationAccountDeletedRunbooks.
/// {@endtemplate}
/// {@macro pulumi_automation_list_automation_account_deleted_runbooks_args_doc}
class const ListAutomationAccountDeletedRunbooksArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'resourceGroupName': resourceGroupName,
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
    );
  }
}
