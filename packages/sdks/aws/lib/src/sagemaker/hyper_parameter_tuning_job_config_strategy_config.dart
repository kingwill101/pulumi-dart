// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_parameter_tuning_job_config_strategy_config_hyperband_strategy_config.dart';

class const HyperParameterTuningJobConfigStrategyConfig({
  /// Hyperband strategy settings. See `hyperbandStrategyConfig`.
  final pulumi.Input<
    HyperParameterTuningJobConfigStrategyConfigHyperbandStrategyConfig?
  >?
  hyperbandStrategyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hyperbandStrategyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobConfigStrategyConfigHyperbandStrategyConfig,
            Map<String, dynamic>
          >(hyperbandStrategyConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hyperbandStrategyConfig: pulumi.decodeOptionalObjectInput(
        map['hyperbandStrategyConfig'],
        HyperParameterTuningJobConfigStrategyConfigHyperbandStrategyConfig
            .fromMap,
      ),
    );
  }
}
