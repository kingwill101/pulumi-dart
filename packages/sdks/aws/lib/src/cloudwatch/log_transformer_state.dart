// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_transformer_transformer_config.dart';

/// Input properties used for looking up and filtering LogTransformer resources.
class const LogTransformerState({
  /// Log group ARN to set the transformer for.
  final pulumi.Input<String?>? logGroupArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Specifies the configuration of the transformer. You must include at least one configuration, and 20 at most. See `transformerConfig` below for details.
  final pulumi.Input<List<LogTransformerTransformerConfig>?>?
  transformerConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logGroupArn': ?logGroupArn,
      'region': ?region,
      'transformerConfigs':
          ?pulumi.Input.mapOptionalInputValue<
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
      logGroupArn: pulumi.decodeOptionalInput(
        map['logGroupArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      transformerConfigs: pulumi.decodeOptionalInput(
        map['transformerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          LogTransformerTransformerConfig.fromMap,
        ),
      ),
    );
  }
}
