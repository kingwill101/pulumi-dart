// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lambda_runtime_management_config_runtime_management_config_args_doc}
/// The set of arguments for RuntimeManagementConfig.
/// {@endtemplate}
/// {@macro pulumi_lambda_runtime_management_config_runtime_management_config_args_doc}
class const RuntimeManagementConfigArgs({
  /// Name or ARN of the Lambda function.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> functionName,

  /// Version of the function. This can be `$LATEST` or a published version number. If omitted, this resource will manage the runtime configuration for `$LATEST`.
  final pulumi.Input<String?>? qualifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the runtime version. Only required when `updateRuntimeOn` is `Manual`.
  final pulumi.Input<String?>? runtimeVersionArn,

  /// Runtime update mode. Valid values are `Auto`, `FunctionUpdate`, and `Manual`. When a function is created, the default mode is `Auto`.
  final pulumi.Input<String?>? updateRuntimeOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionName': functionName,
      'qualifier': ?qualifier,
      'region': ?region,
      'runtimeVersionArn': ?runtimeVersionArn,
      'updateRuntimeOn': ?updateRuntimeOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionName: pulumi.decodeInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      qualifier: pulumi.decodeOptionalInput(
        map['qualifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      runtimeVersionArn: pulumi.decodeOptionalInput(
        map['runtimeVersionArn'],
        pulumi.decodeString,
      ),
      updateRuntimeOn: pulumi.decodeOptionalInput(
        map['updateRuntimeOn'],
        pulumi.decodeString,
      ),
    );
  }
}
