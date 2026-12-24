import 'package:pulumi/pulumi.dart' as pulumi;

/// Load Distribution Targets resource of an application gateway.
enum ApplicationGatewayLoadDistributionAlgorithm(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueRoundRobin("RoundRobin"),
  valueLeastConnections("LeastConnections"),
  valueIpHash("IpHash");

  static ApplicationGatewayLoadDistributionAlgorithm fromValue(String value) =>
      switch (value) {
        "RoundRobin" => .valueRoundRobin,
        "LeastConnections" => .valueLeastConnections,
        "IpHash" => .valueIpHash,
        _ => throw ArgumentError(
          'Unknown ApplicationGatewayLoadDistributionAlgorithm value: $value',
        ),
      };
}
