import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify the type of this network endpoint group. Only LOAD_BALANCING is valid for now.
enum GlobalNetworkEndpointGroupType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  loadBalancing("LOAD_BALANCING");

  static GlobalNetworkEndpointGroupType fromValue(String value) =>
      switch (value) {
        "LOAD_BALANCING" => .loadBalancing,
        _ => throw ArgumentError(
          'Unknown GlobalNetworkEndpointGroupType value: $value',
        ),
      };
}
