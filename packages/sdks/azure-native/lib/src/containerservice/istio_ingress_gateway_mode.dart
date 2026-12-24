import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode of an ingress gateway.
enum IstioIngressGatewayMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueExternal("External"),
  valueInternal("Internal");

  static IstioIngressGatewayMode fromValue(String value) => switch (value) {
    "External" => .valueExternal,
    "Internal" => .valueInternal,
    _ => throw ArgumentError('Unknown IstioIngressGatewayMode value: $value'),
  };
}
