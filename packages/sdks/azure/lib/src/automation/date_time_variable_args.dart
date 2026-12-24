// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_date_time_variable_date_time_variable_args_doc}
/// The set of arguments for DateTimeVariable.
/// {@endtemplate}
/// {@macro pulumi_automation_date_time_variable_date_time_variable_args_doc}
class const DateTimeVariableArgs({
  /// The name of the automation account in which the Variable is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> automationAccountName,

  /// The description of the Automation Variable.
  final pulumi.Input<String?>? description,

  /// Specifies if the Automation Variable is encrypted. Defaults to `false`.
  final pulumi.Input<bool?>? encrypted,

  /// The name of the Automation Variable. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which to create the Automation Variable. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The value of the Automation Variable in the [RFC3339 Section 5.6 Internet Date/Time Format](https://tools.ietf.org/html/rfc3339#section-5.6).
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'description': ?description,
      'encrypted': ?encrypted,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encrypted: pulumi.decodeOptionalInput(
        map['encrypted'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
