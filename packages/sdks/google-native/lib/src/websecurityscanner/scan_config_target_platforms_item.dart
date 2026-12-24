import 'package:pulumi/pulumi.dart' as pulumi;

enum ScanConfigTargetPlatformsItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  targetPlatformUnspecified("TARGET_PLATFORM_UNSPECIFIED"),
  appEngine("APP_ENGINE"),
  compute("COMPUTE"),
  cloudRun("CLOUD_RUN"),
  cloudFunctions("CLOUD_FUNCTIONS");

  static ScanConfigTargetPlatformsItem fromValue(String value) =>
      switch (value) {
        "TARGET_PLATFORM_UNSPECIFIED" => .targetPlatformUnspecified,
        "APP_ENGINE" => .appEngine,
        "COMPUTE" => .compute,
        "CLOUD_RUN" => .cloudRun,
        "CLOUD_FUNCTIONS" => .cloudFunctions,
        _ => throw ArgumentError(
          'Unknown ScanConfigTargetPlatformsItem value: $value',
        ),
      };
}
