import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource power state
enum AzureBareMetalInstancePowerStateEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStarting("starting"),
  valueStarted("started"),
  valueStopping("stopping"),
  valueStopped("stopped"),
  valueRestarting("restarting"),
  valueUnknown("unknown");

  static AzureBareMetalInstancePowerStateEnum fromValue(String value) =>
      switch (value) {
        "starting" => .valueStarting,
        "started" => .valueStarted,
        "stopping" => .valueStopping,
        "stopped" => .valueStopped,
        "restarting" => .valueRestarting,
        "unknown" => .valueUnknown,
        _ => throw ArgumentError(
          'Unknown AzureBareMetalInstancePowerStateEnum value: $value',
        ),
      };
}
