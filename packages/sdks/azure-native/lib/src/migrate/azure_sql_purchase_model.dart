import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the azure SQL purchase model.
enum AzureSqlPurchaseModel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  vCore("VCore"),
  dTU("DTU");

  static AzureSqlPurchaseModel fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "VCore" => .vCore,
    "DTU" => .dTU,
    _ => throw ArgumentError('Unknown AzureSqlPurchaseModel value: $value'),
  };
}
