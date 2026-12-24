import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Runtime type of the Apigee organization based on the Apigee subscription purchased.
enum OrganizationRuntimeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  runtimeTypeUnspecified("RUNTIME_TYPE_UNSPECIFIED"),
  cloud("CLOUD"),
  hybrid("HYBRID");

  static OrganizationRuntimeType fromValue(String value) => switch (value) {
    "RUNTIME_TYPE_UNSPECIFIED" => .runtimeTypeUnspecified,
    "CLOUD" => .cloud,
    "HYBRID" => .hybrid,
    _ => throw ArgumentError('Unknown OrganizationRuntimeType value: $value'),
  };
}
