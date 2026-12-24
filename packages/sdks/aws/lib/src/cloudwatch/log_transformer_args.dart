// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_transformer_transformer_config.dart';

/// {@template pulumi_cloudwatch_log_transformer_log_transformer_args_doc}
/// The set of arguments for LogTransformer.
/// {@endtemplate}
/// {@macro pulumi_cloudwatch_log_transformer_log_transformer_args_doc}
class const LogTransformerArgs({
  /// Log group ARN to set the transformer for.
  required final pulumi.Input<String> logGroupArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Specifies the configuration of the transformer. You must include at least one configuration, and 20 at most. See `transformerConfig` below for details.
  required final pulumi.Input<List<LogTransformerTransformerConfig>>
  transformerConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logGroupArn': logGroupArn,
      'region': ?region,
      'transformerConfigs':
          pulumi.Input.mapInputValue<
            List<LogTransformerTransformerConfig>,
            List<Map<String, dynamic>>
          >(
            transformerConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  LogTransformerTransformerConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroupArn: pulumi.decodeInput(map['logGroupArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      transformerConfigs: pulumi.decodeInput(
        map['transformerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          LogTransformerTransformerConfig.fromMap,
        ),
      ),
    );
  }
}
