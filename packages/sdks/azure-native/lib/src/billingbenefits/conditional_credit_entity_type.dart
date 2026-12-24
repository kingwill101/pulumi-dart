import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of conditional credit entity
enum ConditionalCreditEntityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  primary("Primary"),
  contributor("Contributor");

  static ConditionalCreditEntityType fromValue(String value) => switch (value) {
    "Primary" => .primary,
    "Contributor" => .contributor,
    _ => throw ArgumentError(
      'Unknown ConditionalCreditEntityType value: $value',
    ),
  };
}
