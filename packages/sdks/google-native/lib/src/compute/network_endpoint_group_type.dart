import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify the type of this network endpoint group. Only LOAD_BALANCING is valid for now.
enum NetworkEndpointGroupType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  loadBalancing("LOAD_BALANCING");

  static NetworkEndpointGroupType fromValue(String value) => switch (value) {
    "LOAD_BALANCING" => .loadBalancing,
    _ => throw ArgumentError('Unknown NetworkEndpointGroupType value: $value'),
  };
}
