import 'package:pulumi/pulumi.dart' as pulumi;

/// The indicator to specify if the load balancer peers with the network fabric.
enum FabricPeeringEnabled(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("True"),
  valueFalse("False");

  static FabricPeeringEnabled fromValue(String value) => switch (value) {
    "True" => .valueTrue,
    "False" => .valueFalse,
    _ => throw ArgumentError('Unknown FabricPeeringEnabled value: $value'),
  };
}
