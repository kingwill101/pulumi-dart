import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the mode of the restore.
enum RestoreMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePointInTime("PointInTime");

  static RestoreMode fromValue(String value) => switch (value) {
    "PointInTime" => .valuePointInTime,
    _ => throw ArgumentError('Unknown RestoreMode value: $value'),
  };
}
