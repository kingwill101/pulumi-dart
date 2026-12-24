import 'package:pulumi/pulumi.dart' as pulumi;

/// placement policy azure hybrid benefit opt-in type
enum AzureHybridBenefitType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sqlHost("SqlHost"),
  none("None");

  static AzureHybridBenefitType fromValue(String value) => switch (value) {
    "SqlHost" => .sqlHost,
    "None" => .none,
    _ => throw ArgumentError('Unknown AzureHybridBenefitType value: $value'),
  };
}
