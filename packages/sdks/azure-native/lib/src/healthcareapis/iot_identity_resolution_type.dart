import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines how resource identity is resolved on the destination.
enum IotIdentityResolutionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCreate("Create"),
  valueLookup("Lookup");

  static IotIdentityResolutionType fromValue(String value) => switch (value) {
    "Create" => .valueCreate,
    "Lookup" => .valueLookup,
    _ => throw ArgumentError('Unknown IotIdentityResolutionType value: $value'),
  };
}
