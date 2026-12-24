import 'package:pulumi/pulumi.dart' as pulumi;

/// State of delete protection for the database.
enum DatabaseDeleteProtectionState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  deleteProtectionStateUnspecified("DELETE_PROTECTION_STATE_UNSPECIFIED"),
  deleteProtectionDisabled("DELETE_PROTECTION_DISABLED"),
  deleteProtectionEnabled("DELETE_PROTECTION_ENABLED");

  static DatabaseDeleteProtectionState fromValue(String value) =>
      switch (value) {
        "DELETE_PROTECTION_STATE_UNSPECIFIED" =>
          .deleteProtectionStateUnspecified,
        "DELETE_PROTECTION_DISABLED" => .deleteProtectionDisabled,
        "DELETE_PROTECTION_ENABLED" => .deleteProtectionEnabled,
        _ => throw ArgumentError(
          'Unknown DatabaseDeleteProtectionState value: $value',
        ),
      };
}
