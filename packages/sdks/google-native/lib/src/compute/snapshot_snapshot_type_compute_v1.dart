import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the type of the snapshot.
enum SnapshotSnapshotTypeComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  archive("ARCHIVE"),
  standard("STANDARD");

  static SnapshotSnapshotTypeComputeV1 fromValue(String value) =>
      switch (value) {
        "ARCHIVE" => .archive,
        "STANDARD" => .standard,
        _ => throw ArgumentError(
          'Unknown SnapshotSnapshotTypeComputeV1 value: $value',
        ),
      };
}
