import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines how to handle a trailing slash in the URL path.
enum ServingConfigTrailingSlashBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  trailingSlashBehaviorUnspecified("TRAILING_SLASH_BEHAVIOR_UNSPECIFIED"),
  add("ADD"),
  remove("REMOVE");

  static ServingConfigTrailingSlashBehavior fromValue(String value) =>
      switch (value) {
        "TRAILING_SLASH_BEHAVIOR_UNSPECIFIED" =>
          .trailingSlashBehaviorUnspecified,
        "ADD" => .add,
        "REMOVE" => .remove,
        _ => throw ArgumentError(
          'Unknown ServingConfigTrailingSlashBehavior value: $value',
        ),
      };
}
