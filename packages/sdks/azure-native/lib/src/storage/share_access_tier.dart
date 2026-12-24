import 'package:pulumi/pulumi.dart' as pulumi;

/// Access tier for specific share. GpV2 account can choose between TransactionOptimized (default), Hot, and Cool. FileStorage account can choose Premium.
enum ShareAccessTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTransactionOptimized("TransactionOptimized"),
  valueHot("Hot"),
  valueCool("Cool"),
  valuePremium("Premium");

  static ShareAccessTier fromValue(String value) => switch (value) {
    "TransactionOptimized" => .valueTransactionOptimized,
    "Hot" => .valueHot,
    "Cool" => .valueCool,
    "Premium" => .valuePremium,
    _ => throw ArgumentError('Unknown ShareAccessTier value: $value'),
  };
}
