import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether to clean up previous operation when Linker is updating or deleting
enum DeleteOrUpdateBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valueForcedCleanup("ForcedCleanup");

  static DeleteOrUpdateBehavior fromValue(String value) => switch (value) {
    "Default" => .valueDefault,
    "ForcedCleanup" => .valueForcedCleanup,
    _ => throw ArgumentError('Unknown DeleteOrUpdateBehavior value: $value'),
  };
}
