import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the key property.
enum ReferenceDataKeyPropertyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueString("String"),
  valueDouble("Double"),
  valueBool("Bool"),
  valueDateTime("DateTime");

  static ReferenceDataKeyPropertyType fromValue(String value) =>
      switch (value) {
        "String" => .valueString,
        "Double" => .valueDouble,
        "Bool" => .valueBool,
        "DateTime" => .valueDateTime,
        _ => throw ArgumentError(
          'Unknown ReferenceDataKeyPropertyType value: $value',
        ),
      };
}
