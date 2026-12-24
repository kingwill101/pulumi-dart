import 'package:pulumi/pulumi.dart' as pulumi;

/// Family of an application gateway SKU.
enum ApplicationGatewaySkuFamily(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGeneration1("Generation_1"),
  valueGeneration2("Generation_2");

  static ApplicationGatewaySkuFamily fromValue(String value) => switch (value) {
    "Generation_1" => .valueGeneration1,
    "Generation_2" => .valueGeneration2,
    _ => throw ArgumentError(
      'Unknown ApplicationGatewaySkuFamily value: $value',
    ),
  };
}
