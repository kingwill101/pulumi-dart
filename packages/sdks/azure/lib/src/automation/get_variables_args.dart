// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_get_variables_get_variables_args_doc}
/// Arguments for getVariables.
/// {@endtemplate}
/// {@macro pulumi_automation_get_variables_get_variables_args_doc}
class const GetVariablesArgs({
  /// The resource ID of the automation account.
  required final pulumi.Input<String> automationAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'automationAccountId': automationAccountId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountId: pulumi.decodeInput(
        map['automationAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
