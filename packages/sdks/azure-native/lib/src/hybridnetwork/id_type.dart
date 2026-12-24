import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource reference arm id type.
enum IdType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueOpen("Open"),
  valueSecret("Secret");

  static IdType fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Open" => .valueOpen,
    "Secret" => .valueSecret,
    _ => throw ArgumentError('Unknown IdType value: $value'),
  };
}
