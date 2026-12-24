import 'package:pulumi/pulumi.dart' as pulumi;

/// Assessment project status.
enum ProjectStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueActive("Active"),
  valueInactive("Inactive");

  static ProjectStatus fromValue(String value) => switch (value) {
    "Active" => .valueActive,
    "Inactive" => .valueInactive,
    _ => throw ArgumentError('Unknown ProjectStatus value: $value'),
  };
}
