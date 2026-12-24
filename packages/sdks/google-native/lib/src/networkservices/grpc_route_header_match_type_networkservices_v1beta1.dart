import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Specifies how to match against the value of the header. If not specified, a default value of EXACT is used.
enum GrpcRouteHeaderMatchTypeNetworkservicesV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  exact("EXACT"),
  regularExpression("REGULAR_EXPRESSION");

  static GrpcRouteHeaderMatchTypeNetworkservicesV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "EXACT" => .exact,
    "REGULAR_EXPRESSION" => .regularExpression,
    _ => throw ArgumentError(
      'Unknown GrpcRouteHeaderMatchTypeNetworkservicesV1beta1 value: $value',
    ),
  };
}
