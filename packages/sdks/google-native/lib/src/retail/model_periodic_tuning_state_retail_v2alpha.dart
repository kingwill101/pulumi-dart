import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The state of periodic tuning. The period we use is 3 months - to do a one-off tune earlier use the `TuneModel` method. Default value is `PERIODIC_TUNING_ENABLED`.
enum ModelPeriodicTuningStateRetailV2alpha(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  periodicTuningStateUnspecified("PERIODIC_TUNING_STATE_UNSPECIFIED"),
  periodicTuningDisabled("PERIODIC_TUNING_DISABLED"),
  allTuningDisabled("ALL_TUNING_DISABLED"),
  periodicTuningEnabled("PERIODIC_TUNING_ENABLED");

  static ModelPeriodicTuningStateRetailV2alpha fromValue(String value) =>
      switch (value) {
        "PERIODIC_TUNING_STATE_UNSPECIFIED" => .periodicTuningStateUnspecified,
        "PERIODIC_TUNING_DISABLED" => .periodicTuningDisabled,
        "ALL_TUNING_DISABLED" => .allTuningDisabled,
        "PERIODIC_TUNING_ENABLED" => .periodicTuningEnabled,
        _ => throw ArgumentError(
          'Unknown ModelPeriodicTuningStateRetailV2alpha value: $value',
        ),
      };
}
