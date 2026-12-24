import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Routing Mode. Default value is set to GLOBAL. For type = PRIVATE_SERVICE_ACCESS, this field can be set to GLOBAL or REGIONAL, for other types only GLOBAL is supported.
enum PrivateConnectionRoutingMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  routingModeUnspecified("ROUTING_MODE_UNSPECIFIED"),
  global("GLOBAL"),
  regional("REGIONAL");

  static PrivateConnectionRoutingMode fromValue(String value) =>
      switch (value) {
        "ROUTING_MODE_UNSPECIFIED" => .routingModeUnspecified,
        "GLOBAL" => .global,
        "REGIONAL" => .regional,
        _ => throw ArgumentError(
          'Unknown PrivateConnectionRoutingMode value: $value',
        ),
      };
}
