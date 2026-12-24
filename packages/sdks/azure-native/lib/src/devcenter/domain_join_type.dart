import 'package:pulumi/pulumi.dart' as pulumi;

/// AAD Join type.
enum DomainJoinType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHybridAzureADJoin("HybridAzureADJoin"),
  valueAzureADJoin("AzureADJoin");

  static DomainJoinType fromValue(String value) => switch (value) {
    "HybridAzureADJoin" => .valueHybridAzureADJoin,
    "AzureADJoin" => .valueAzureADJoin,
    _ => throw ArgumentError('Unknown DomainJoinType value: $value'),
  };
}
