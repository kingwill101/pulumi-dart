// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_get_date_time_variable_get_date_time_variable_args_doc}
/// Arguments for getDateTimeVariable.
/// {@endtemplate}
/// {@macro pulumi_automation_get_date_time_variable_get_date_time_variable_args_doc}
class const GetDateTimeVariableArgs({
  /// The name of the automation account in which the Automation Variable exists.
  required final pulumi.Input<String> automationAccountName,

  /// The name of the Automation Variable.
  required final pulumi.Input<String> name,

  /// The Name of the Resource Group where the automation account exists.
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
