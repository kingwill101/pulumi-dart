// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_scaling_config_function_scaling_config.dart';
import 'function_scaling_config_timeouts.dart';

/// Input properties used for looking up and filtering FunctionScalingConfig resources.
class const FunctionScalingConfigState({
  /// ARN of the Lambda function.
  final pulumi.Input<String?>? functionArn,

  /// Name or ARN of the Lambda function. Changing this forces a new resource.
  final pulumi.Input<String?>? functionName,

  /// Scaling configuration block. See `functionScalingConfig` Block below.
  final pulumi.Input<FunctionScalingConfigFunctionScalingConfig?>?
  functionScalingConfig,

  /// State of the function after the scaling configuration was applied. This reflects the state reported by the most recent create or update and is not refreshed on read.
  final pulumi.Input<String?>? functionState,

  /// Qualifier for the scaling configuration. Valid values: `$LATEST.PUBLISHED` to target the latest published version, or a specific numeric version number (e.g., `1`). Changing this forces a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? qualifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<FunctionScalingConfigTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionArn': ?functionArn,
      'functionName': ?functionName,
      'functionScalingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionScalingConfigFunctionScalingConfig,
            Map<String, dynamic>
          >(functionScalingConfig, (value) => value.toMap()),
      'functionState': ?functionState,
      'qualifier': ?qualifier,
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
      functionArn: pulumi.decodeOptionalInput(
        map['functionArn'],
        pulumi.decodeString,
      ),
      functionName: pulumi.decodeOptionalInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      functionScalingConfig: pulumi.decodeOptionalObjectInput(
        map['functionScalingConfig'],
        FunctionScalingConfigFunctionScalingConfig.fromMap,
      ),
      functionState: pulumi.decodeOptionalInput(
        map['functionState'],
        pulumi.decodeString,
      ),
      qualifier: pulumi.decodeOptionalInput(
        map['qualifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        FunctionScalingConfigTimeouts.fromMap,
      ),
    );
  }
}
