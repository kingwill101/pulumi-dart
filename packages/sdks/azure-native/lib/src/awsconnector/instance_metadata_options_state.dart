import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum InstanceMetadataOptionsState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  applied("applied"),
  pending("pending");

  static InstanceMetadataOptionsState fromValue(String value) =>
      switch (value) {
        "applied" => .applied,
        "pending" => .pending,
        _ => throw ArgumentError(
          'Unknown InstanceMetadataOptionsState value: $value',
        ),
      };
}
