import 'package:pulumi/pulumi.dart' as pulumi;

/// admin state - if set to false, the address is removed from the pool
enum LoadBalancerBackendAddressAdminState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  up("Up"),
  down("Down");

  static LoadBalancerBackendAddressAdminState fromValue(String value) =>
      switch (value) {
        "Up" => .up,
        "Down" => .down,
        _ => throw ArgumentError(
          'Unknown LoadBalancerBackendAddressAdminState value: $value',
        ),
      };
}
