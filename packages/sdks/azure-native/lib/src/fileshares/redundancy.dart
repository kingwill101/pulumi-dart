import 'package:pulumi/pulumi.dart' as pulumi;

/// The chosen redundancy level of the file share.
enum Redundancy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  local("Local"),
  zone("Zone");

  static Redundancy fromValue(String value) => switch (value) {
    "Local" => .local,
    "Zone" => .zone,
    _ => throw ArgumentError('Unknown Redundancy value: $value'),
  };
}
