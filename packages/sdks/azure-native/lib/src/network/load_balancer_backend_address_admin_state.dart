import 'package:pulumi/pulumi.dart' as pulumi;

/// A list of administrative states which once set can override health probe so that Load Balancer will always forward new connections to backend, or deny new connections and reset existing connections.
enum LoadBalancerBackendAddressAdminState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueUp("Up"),
  valueDown("Down");

  static LoadBalancerBackendAddressAdminState fromValue(String value) =>
      switch (value) {
        "None" => .valueNone,
        "Up" => .valueUp,
        "Down" => .valueDown,
        _ => throw ArgumentError(
          'Unknown LoadBalancerBackendAddressAdminState value: $value',
        ),
      };
}
