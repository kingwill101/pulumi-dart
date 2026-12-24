import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource power state
enum AzureLargeInstancePowerStateEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  starting("starting"),
  started("started"),
  stopping("stopping"),
  stopped("stopped"),
  restarting("restarting"),
  unknown("unknown");

  static AzureLargeInstancePowerStateEnum fromValue(String value) =>
      switch (value) {
        "starting" => .starting,
        "started" => .started,
        "stopping" => .stopping,
        "stopped" => .stopped,
        "restarting" => .restarting,
        "unknown" => .unknown,
        _ => throw ArgumentError(
          'Unknown AzureLargeInstancePowerStateEnum value: $value',
        ),
      };
}
