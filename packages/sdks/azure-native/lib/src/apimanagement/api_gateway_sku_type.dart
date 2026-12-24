import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of the Sku.
enum ApiGatewaySkuType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valueWorkspaceGatewayStandard("WorkspaceGatewayStandard"),
  valueWorkspaceGatewayPremium("WorkspaceGatewayPremium");

  static ApiGatewaySkuType fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "WorkspaceGatewayStandard" => .valueWorkspaceGatewayStandard,
    "WorkspaceGatewayPremium" => .valueWorkspaceGatewayPremium,
    _ => throw ArgumentError('Unknown ApiGatewaySkuType value: $value'),
  };
}
