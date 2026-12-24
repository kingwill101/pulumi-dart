import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. All backend services and forwarding rules referenced by this extension must share the same load balancing scheme. Supported values: `INTERNAL_MANAGED`, `EXTERNAL_MANAGED`. For more information, refer to [Choosing a load balancer](https://cloud.google.com/load-balancing/docs/backend-service).
enum LbTrafficExtensionLoadBalancingScheme(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  loadBalancingSchemeUnspecified("LOAD_BALANCING_SCHEME_UNSPECIFIED"),
  internalManaged("INTERNAL_MANAGED"),
  externalManaged("EXTERNAL_MANAGED");

  static LbTrafficExtensionLoadBalancingScheme fromValue(String value) =>
      switch (value) {
        "LOAD_BALANCING_SCHEME_UNSPECIFIED" => .loadBalancingSchemeUnspecified,
        "INTERNAL_MANAGED" => .internalManaged,
        "EXTERNAL_MANAGED" => .externalManaged,
        _ => throw ArgumentError(
          'Unknown LbTrafficExtensionLoadBalancingScheme value: $value',
        ),
      };
}
