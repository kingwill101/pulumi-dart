// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_runtimeconfig_v1beta1_get_variable_args_doc}
/// Arguments for getVariable.
/// {@endtemplate}
/// {@macro pulumi_runtimeconfig_v1beta1_get_variable_args_doc}
class const GetVariableArgs({
  required final pulumi.Input<String> configId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> variableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configId': configId,
      'project': ?project,
      'variableId': variableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configId: pulumi.decodeInput(map['configId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      variableId: pulumi.decodeInput(map['variableId'], pulumi.decodeString),
    );
  }
}
