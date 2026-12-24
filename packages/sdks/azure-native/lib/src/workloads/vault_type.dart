import 'package:pulumi/pulumi.dart' as pulumi;

/// The vault type, whether it is existing or has to be created.
enum VaultType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueExisting("Existing"),
  valueNew("New");

  static VaultType fromValue(String value) => switch (value) {
    "Existing" => .valueExisting,
    "New" => .valueNew,
    _ => throw ArgumentError('Unknown VaultType value: $value'),
  };
}
