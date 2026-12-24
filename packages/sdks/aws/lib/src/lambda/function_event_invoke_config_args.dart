// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_event_invoke_config_destination_config.dart';

/// {@template pulumi_lambda_function_event_invoke_config_function_event_invoke_config_args_doc}
/// The set of arguments for FunctionEventInvokeConfig.
/// {@endtemplate}
/// {@macro pulumi_lambda_function_event_invoke_config_function_event_invoke_config_args_doc}
class const FunctionEventInvokeConfigArgs({
  /// Configuration block with destination configuration. See below.
  final pulumi.Input<FunctionEventInvokeConfigDestinationConfig?>?
  destinationConfig,

  /// Name or ARN of the Lambda Function, omitting any version or alias qualifier.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> functionName,

  /// Maximum age of a request that Lambda sends to a function for processing in seconds. Valid values between 60 and 21600.
  final pulumi.Input<int?>? maximumEventAgeInSeconds,

  /// Maximum number of times to retry when the function returns an error. Valid values between 0 and 2. Defaults to 2.
  final pulumi.Input<int?>? maximumRetryAttempts,

  /// Lambda Function published version, `$LATEST`, or Lambda Alias name.
  final pulumi.Input<String?>? qualifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionEventInvokeConfigDestinationConfig,
            Map<String, dynamic>
          >(destinationConfig, (value) => value.toMap()),
      'functionName': functionName,
      'maximumEventAgeInSeconds': ?maximumEventAgeInSeconds,
      'maximumRetryAttempts': ?maximumRetryAttempts,
      'qualifier': ?qualifier,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationConfig: pulumi.decodeOptionalObjectInput(
        map['destinationConfig'],
        FunctionEventInvokeConfigDestinationConfig.fromMap,
      ),
      functionName: pulumi.decodeInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      maximumEventAgeInSeconds: pulumi.decodeOptionalInput(
        map['maximumEventAgeInSeconds'],
        pulumi.decodeInt,
      ),
      maximumRetryAttempts: pulumi.decodeOptionalInput(
        map['maximumRetryAttempts'],
        pulumi.decodeInt,
      ),
      qualifier: pulumi.decodeOptionalInput(
        map['qualifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
