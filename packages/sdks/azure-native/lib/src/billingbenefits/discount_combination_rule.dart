import 'package:pulumi/pulumi.dart' as pulumi;

/// The discount combination rule when there are multiple applicable custom prices. Validation: Required. Supported values are Stackable and BestOf.
enum DiscountCombinationRule(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bestOf("BestOf"),
  stackable("Stackable");

  static DiscountCombinationRule fromValue(String value) => switch (value) {
    "BestOf" => .bestOf,
    "Stackable" => .stackable,
    _ => throw ArgumentError('Unknown DiscountCombinationRule value: $value'),
  };
}
