import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Instance type.
enum InstanceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  basic("BASIC"),
  enterprise("ENTERPRISE"),
  developer("DEVELOPER");

  static InstanceType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "BASIC" => .basic,
    "ENTERPRISE" => .enterprise,
    "DEVELOPER" => .developer,
    _ => throw ArgumentError('Unknown InstanceType value: $value'),
  };
}
