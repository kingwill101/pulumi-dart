import 'package:pulumi/pulumi.dart' as pulumi;

/// The platform of the test history. - In response: always set. Returns the platform of the last execution if unknown.
enum HistoryTestPlatform(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknownPlatform("unknownPlatform"),
  android("android"),
  ios("ios");

  static HistoryTestPlatform fromValue(String value) => switch (value) {
    "unknownPlatform" => .unknownPlatform,
    "android" => .android,
    "ios" => .ios,
    _ => throw ArgumentError('Unknown HistoryTestPlatform value: $value'),
  };
}
