import 'package:pulumi/pulumi.dart' as pulumi;

/// The tier of the tenant.
enum CIAMResourceSKUTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueA0("A0");

  static CIAMResourceSKUTier fromValue(String value) => switch (value) {
    "A0" => .valueA0,
    _ => throw ArgumentError('Unknown CIAMResourceSKUTier value: $value'),
  };
}
