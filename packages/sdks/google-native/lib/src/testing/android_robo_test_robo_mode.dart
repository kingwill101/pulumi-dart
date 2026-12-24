import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode in which Robo should run. Most clients should allow the server to populate this field automatically.
enum AndroidRoboTestRoboMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  roboModeUnspecified("ROBO_MODE_UNSPECIFIED"),
  roboVersion1("ROBO_VERSION_1"),
  roboVersion2("ROBO_VERSION_2");

  static AndroidRoboTestRoboMode fromValue(String value) => switch (value) {
    "ROBO_MODE_UNSPECIFIED" => .roboModeUnspecified,
    "ROBO_VERSION_1" => .roboVersion1,
    "ROBO_VERSION_2" => .roboVersion2,
    _ => throw ArgumentError('Unknown AndroidRoboTestRoboMode value: $value'),
  };
}
