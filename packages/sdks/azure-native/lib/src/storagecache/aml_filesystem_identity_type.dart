import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of identity used for the resource.
enum AmlFilesystemIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUserAssigned("UserAssigned"),
  valueNone("None");

  static AmlFilesystemIdentityType fromValue(String value) => switch (value) {
    "UserAssigned" => .valueUserAssigned,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown AmlFilesystemIdentityType value: $value'),
  };
}
