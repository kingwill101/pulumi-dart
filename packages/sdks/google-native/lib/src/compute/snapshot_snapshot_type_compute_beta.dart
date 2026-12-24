import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the type of the snapshot.
enum SnapshotSnapshotTypeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  archive("ARCHIVE"),
  standard("STANDARD");

  static SnapshotSnapshotTypeComputeBeta fromValue(String value) =>
      switch (value) {
        "ARCHIVE" => .archive,
        "STANDARD" => .standard,
        _ => throw ArgumentError(
          'Unknown SnapshotSnapshotTypeComputeBeta value: $value',
        ),
      };
}
