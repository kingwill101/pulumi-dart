import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Type of the private cloud. Defaults to STANDARD.
enum PrivateCloudType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standard("STANDARD"),
  timeLimited("TIME_LIMITED"),
  stretched("STRETCHED");

  static PrivateCloudType fromValue(String value) => switch (value) {
    "STANDARD" => .standard,
    "TIME_LIMITED" => .timeLimited,
    "STRETCHED" => .stretched,
    _ => throw ArgumentError('Unknown PrivateCloudType value: $value'),
  };
}
