import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Specifies how to match against the name. If not specified, a default value of "EXACT" is used.
enum GrpcRouteMethodMatchType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  exact("EXACT"),
  regularExpression("REGULAR_EXPRESSION");

  static GrpcRouteMethodMatchType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "EXACT" => .exact,
    "REGULAR_EXPRESSION" => .regularExpression,
    _ => throw ArgumentError('Unknown GrpcRouteMethodMatchType value: $value'),
  };
}
