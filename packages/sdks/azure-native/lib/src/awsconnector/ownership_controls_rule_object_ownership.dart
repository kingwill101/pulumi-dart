import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies an object ownership rule.
enum OwnershipControlsRuleObjectOwnership(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bucketOwnerEnforced("BucketOwnerEnforced"),
  bucketOwnerPreferred("BucketOwnerPreferred"),
  objectWriter("ObjectWriter");

  static OwnershipControlsRuleObjectOwnership fromValue(String value) =>
      switch (value) {
        "BucketOwnerEnforced" => .bucketOwnerEnforced,
        "BucketOwnerPreferred" => .bucketOwnerPreferred,
        "ObjectWriter" => .objectWriter,
        _ => throw ArgumentError(
          'Unknown OwnershipControlsRuleObjectOwnership value: $value',
        ),
      };
}
