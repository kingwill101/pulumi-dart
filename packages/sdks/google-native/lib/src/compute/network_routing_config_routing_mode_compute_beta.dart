import 'package:pulumi/pulumi.dart' as pulumi;

/// The network-wide routing mode to use. If set to REGIONAL, this network's Cloud Routers will only advertise routes with subnets of this network in the same region as the router. If set to GLOBAL, this network's Cloud Routers will advertise routes with all subnets of this network, across regions.
enum NetworkRoutingConfigRoutingModeComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  global("GLOBAL"),
  regional("REGIONAL");

  static NetworkRoutingConfigRoutingModeComputeBeta fromValue(String value) =>
      switch (value) {
        "GLOBAL" => .global,
        "REGIONAL" => .regional,
        _ => throw ArgumentError(
          'Unknown NetworkRoutingConfigRoutingModeComputeBeta value: $value',
        ),
      };
}
