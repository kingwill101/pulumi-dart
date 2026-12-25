import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_function_variable_function_variable_args_doc}
/// The set of arguments for FunctionVariable.
/// {@endtemplate}
/// {@macro pulumi_index_function_variable_function_variable_args_doc}
class const FunctionVariableArgs({
  /// The function ID this variable belongs to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> functionId,

  /// The variable key (name).
  required final pulumi.Input<String> key,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// Whether the variable is secret. Secret variables can only be updated or deleted, never read.
  final pulumi.Input<bool?>? secret,

  /// The variable value. Stored in Terraform state; prefer value_wo, which is not. Exactly one of value or valueWo must be set.
  final pulumi.Input<String?>? value,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The variable value, as a write-only argument. Read from the configuration during apply and never persisted. Change valueWoVersion to apply a new value, since Terraform cannot detect a change in a value it does not store. Requires Terraform 1.11 or later.
  final pulumi.Input<String?>? valueWo,

  /// Increment to apply a changed value_wo.
  final pulumi.Input<int?>? valueWoVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionId': functionId,
      'key': key,
      'projectId': ?projectId,
      'secret': ?secret,
      'value': ?value,
      'valueWo': ?valueWo,
      'valueWoVersion': ?valueWoVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionId: pulumi.decodeInput(map['functionId'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeBool),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      valueWo: pulumi.decodeOptionalInput(map['valueWo'], pulumi.decodeString),
      valueWoVersion: pulumi.decodeOptionalInput(
        map['valueWoVersion'],
        pulumi.decodeInt,
      ),
    );
  }
}
