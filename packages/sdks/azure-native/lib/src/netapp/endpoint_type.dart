import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether the local volume is the source or destination for the Volume Replication
enum EndpointType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSrc("src"),
  valueDst("dst");

  static EndpointType fromValue(String value) => switch (value) {
    "src" => .valueSrc,
    "dst" => .valueDst,
    _ => throw ArgumentError('Unknown EndpointType value: $value'),
  };
}
