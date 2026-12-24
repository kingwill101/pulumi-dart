// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'invocation_logging_configuration_logging_config.dart';

/// {@template pulumi_bedrockmodel_invocation_logging_configuration_invocation_logging_configuration_args_doc}
/// The set of arguments for InvocationLoggingConfiguration.
/// {@endtemplate}
/// {@macro pulumi_bedrockmodel_invocation_logging_configuration_invocation_logging_configuration_args_doc}
class const InvocationLoggingConfigurationArgs({
  /// Logging configuration values to set. See `loggingConfig` Block for details.
  required final pulumi.Input<InvocationLoggingConfigurationLoggingConfig>
  loggingConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loggingConfig':
          pulumi.Input.mapInputValue<
            InvocationLoggingConfigurationLoggingConfig,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loggingConfig: pulumi.decodeObjectInput(
        map['loggingConfig'],
        InvocationLoggingConfigurationLoggingConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
