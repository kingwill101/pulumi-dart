import 'package:pulumi/pulumi.dart' as pulumi;

/// The opt out headers.
enum OptOutHeaderType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  systemDataCreatedByLastModifiedBy("SystemDataCreatedByLastModifiedBy");

  static OptOutHeaderType fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "SystemDataCreatedByLastModifiedBy" => .systemDataCreatedByLastModifiedBy,
    _ => throw ArgumentError('Unknown OptOutHeaderType value: $value'),
  };
}
