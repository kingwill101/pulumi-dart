import 'package:pulumi/pulumi.dart' as pulumi;

enum CompositeTypeStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknownStatus("UNKNOWN_STATUS"),
  deprecated("DEPRECATED"),
  experimental("EXPERIMENTAL"),
  supported("SUPPORTED");

  static CompositeTypeStatus fromValue(String value) => switch (value) {
    "UNKNOWN_STATUS" => .unknownStatus,
    "DEPRECATED" => .deprecated,
    "EXPERIMENTAL" => .experimental,
    "SUPPORTED" => .supported,
    _ => throw ArgumentError('Unknown CompositeTypeStatus value: $value'),
  };
}
