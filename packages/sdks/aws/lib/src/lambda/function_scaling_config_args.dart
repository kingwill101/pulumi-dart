// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_scaling_config_function_scaling_config.dart';
import 'function_scaling_config_timeouts.dart';

/// {@template pulumi_lambda_function_scaling_config_function_scaling_config_args_doc}
/// The set of arguments for FunctionScalingConfig.
/// {@endtemplate}
/// {@macro pulumi_lambda_function_scaling_config_function_scaling_config_args_doc}
class const FunctionScalingConfigArgs({
  /// Name or ARN of the Lambda function. Changing this forces a new resource.
  required final pulumi.Input<String> functionName,

  /// Scaling configuration block. See `functionScalingConfig` Block below.
  required final pulumi.Input<FunctionScalingConfigFunctionScalingConfig>
  functionScalingConfig,

  /// Qualifier for the scaling configuration. Valid values: `$LATEST.PUBLISHED` to target the latest published version, or a specific numeric version number (e.g., `1`). Changing this forces a new resource.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> qualifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<FunctionScalingConfigTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionName': functionName,
      'functionScalingConfig':
          pulumi.Input.mapInputValue<
            FunctionScalingConfigFunctionScalingConfig,
            Map<String, dynamic>
          >(functionScalingConfig, (value) => value.toMap()),
      'qualifier': qualifier,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionScalingConfigTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionName: pulumi.decodeInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      functionScalingConfig: pulumi.decodeObjectInput(
        map['functionScalingConfig'],
        FunctionScalingConfigFunctionScalingConfig.fromMap,
      ),
      qualifier: pulumi.decodeInput(map['qualifier'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        FunctionScalingConfigTimeouts.fromMap,
      ),
    );
  }
}
