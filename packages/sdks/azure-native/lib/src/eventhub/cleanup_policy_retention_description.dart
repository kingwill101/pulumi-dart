import 'package:pulumi/pulumi.dart' as pulumi;

/// Enumerates the possible values for cleanup policy
enum CleanupPolicyRetentionDescription(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDelete("Delete"),
  valueCompact("Compact");

  static CleanupPolicyRetentionDescription fromValue(String value) =>
      switch (value) {
        "Delete" => .valueDelete,
        "Compact" => .valueCompact,
        _ => throw ArgumentError(
          'Unknown CleanupPolicyRetentionDescription value: $value',
        ),
      };
}
