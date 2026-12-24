import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of identity used for the image template. The type 'None' will remove any identities from the image template.
enum ResourceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUserAssigned("UserAssigned"),
  valueNone("None");

  static ResourceIdentityType fromValue(String value) => switch (value) {
    "UserAssigned" => .valueUserAssigned,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown ResourceIdentityType value: $value'),
  };
}
