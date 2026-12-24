import 'package:pulumi/pulumi.dart' as pulumi;

/// Access tier for specific share. GpV2 account can choose between TransactionOptimized (default), Hot, and Cool. FileStorage account can choose Premium. Learn more at: https://learn.microsoft.com/en-us/rest/api/storagerp/file-shares/create?tabs=HTTP#shareaccesstier
enum AzureFileShareAccessTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cool("Cool"),
  hot("Hot"),
  premium("Premium"),
  transactionOptimized("TransactionOptimized");

  static AzureFileShareAccessTier fromValue(String value) => switch (value) {
    "Cool" => .cool,
    "Hot" => .hot,
    "Premium" => .premium,
    "TransactionOptimized" => .transactionOptimized,
    _ => throw ArgumentError('Unknown AzureFileShareAccessTier value: $value'),
  };
}
