import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Defines the behavior for handling the situation where sets of namespaced resources being restored already exist in the target cluster. This MUST be set to a value other than NAMESPACED_RESOURCE_RESTORE_MODE_UNSPECIFIED.
enum RestoreConfigNamespacedResourceRestoreMode(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  namespacedResourceRestoreModeUnspecified(
    "NAMESPACED_RESOURCE_RESTORE_MODE_UNSPECIFIED",
  ),
  deleteAndRestore("DELETE_AND_RESTORE"),
  failOnConflict("FAIL_ON_CONFLICT");

  static RestoreConfigNamespacedResourceRestoreMode fromValue(String value) =>
      switch (value) {
        "NAMESPACED_RESOURCE_RESTORE_MODE_UNSPECIFIED" =>
          .namespacedResourceRestoreModeUnspecified,
        "DELETE_AND_RESTORE" => .deleteAndRestore,
        "FAIL_ON_CONFLICT" => .failOnConflict,
        _ => throw ArgumentError(
          'Unknown RestoreConfigNamespacedResourceRestoreMode value: $value',
        ),
      };
}
