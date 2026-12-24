import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The optimization strategy of the job. The default is `AUTODETECT`.
enum JobOptimization(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  optimizationStrategyUnspecified("OPTIMIZATION_STRATEGY_UNSPECIFIED"),
  autodetect("AUTODETECT"),
  disabled("DISABLED");

  static JobOptimization fromValue(String value) => switch (value) {
    "OPTIMIZATION_STRATEGY_UNSPECIFIED" => .optimizationStrategyUnspecified,
    "AUTODETECT" => .autodetect,
    "DISABLED" => .disabled,
    _ => throw ArgumentError('Unknown JobOptimization value: $value'),
  };
}
