import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify the type of this network endpoint group. Only LOAD_BALANCING is valid for now.
enum RegionNetworkEndpointGroupType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  loadBalancing("LOAD_BALANCING");

  static RegionNetworkEndpointGroupType fromValue(String value) =>
      switch (value) {
        "LOAD_BALANCING" => .loadBalancing,
        _ => throw ArgumentError(
          'Unknown RegionNetworkEndpointGroupType value: $value',
        ),
      };
}
