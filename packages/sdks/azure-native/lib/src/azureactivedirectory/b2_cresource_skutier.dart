import 'package:pulumi/pulumi.dart' as pulumi;

/// The tier of the tenant.
enum B2CResourceSKUTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueA0("A0");

  static B2CResourceSKUTier fromValue(String value) => switch (value) {
    "A0" => .valueA0,
    _ => throw ArgumentError('Unknown B2CResourceSKUTier value: $value'),
  };
}
