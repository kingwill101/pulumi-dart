// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_variable_args_doc}
/// The set of arguments for Variable.
/// {@endtemplate}
/// {@macro pulumi_automation_variable_args_doc}
class const VariableArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// Gets or sets the description of the variable.
  final pulumi.Input<String?>? description,

  /// Gets or sets the encrypted flag of the variable.
  final pulumi.Input<bool?>? isEncrypted,

  /// Gets or sets the name of the variable.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets the value of the variable.
  final pulumi.Input<String?>? value,

  /// The name of variable.
  final pulumi.Input<String?>? variableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'description': ?description,
      'isEncrypted': ?isEncrypted,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'value': ?value,
      'variableName': ?variableName,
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
      isEncrypted: pulumi.decodeOptionalInput(
        map['isEncrypted'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      variableName: pulumi.decodeOptionalInput(
        map['variableName'],
        pulumi.decodeString,
      ),
    );
  }
}
