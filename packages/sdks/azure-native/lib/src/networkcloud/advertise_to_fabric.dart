import 'package:pulumi/pulumi.dart' as pulumi;

/// The indicator of if this advertisement is also made to the network fabric associated with the Network Cloud Cluster. This field is ignored if fabricPeeringEnabled is set to False.
enum AdvertiseToFabric(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("True"),
  valueFalse("False");

  static AdvertiseToFabric fromValue(String value) => switch (value) {
    "True" => .valueTrue,
    "False" => .valueFalse,
    _ => throw ArgumentError('Unknown AdvertiseToFabric value: $value'),
  };
}
