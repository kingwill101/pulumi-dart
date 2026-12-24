import 'package:pulumi/pulumi.dart' as pulumi;

/// Lock mode.
enum AssignmentLockMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueAllResourcesReadOnly("AllResourcesReadOnly"),
  valueAllResourcesDoNotDelete("AllResourcesDoNotDelete");

  static AssignmentLockMode fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "AllResourcesReadOnly" => .valueAllResourcesReadOnly,
    "AllResourcesDoNotDelete" => .valueAllResourcesDoNotDelete,
    _ => throw ArgumentError('Unknown AssignmentLockMode value: $value'),
  };
}
