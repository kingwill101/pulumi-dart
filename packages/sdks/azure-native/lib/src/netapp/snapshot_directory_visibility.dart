import 'package:pulumi/pulumi.dart' as pulumi;

/// Controls the visibility of the volume's read-only snapshot directory, which provides access to each of the volume's snapshots.
enum SnapshotDirectoryVisibility(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hidden("Hidden"),
  visible("Visible");

  static SnapshotDirectoryVisibility fromValue(String value) => switch (value) {
    "Hidden" => .hidden,
    "Visible" => .visible,
    _ => throw ArgumentError(
      'Unknown SnapshotDirectoryVisibility value: $value',
    ),
  };
}
