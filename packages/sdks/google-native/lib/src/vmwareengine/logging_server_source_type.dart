import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of component that produces logs that will be forwarded to this logging server.
enum LoggingServerSourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sourceTypeUnspecified("SOURCE_TYPE_UNSPECIFIED"),
  esxi("ESXI"),
  vcsa("VCSA");

  static LoggingServerSourceType fromValue(String value) => switch (value) {
    "SOURCE_TYPE_UNSPECIFIED" => .sourceTypeUnspecified,
    "ESXI" => .esxi,
    "VCSA" => .vcsa,
    _ => throw ArgumentError('Unknown LoggingServerSourceType value: $value'),
  };
}
