import 'package:pulumi/pulumi.dart' as pulumi;

/// Static routing enrichment value type. For e.g. this property value can be 'String'.
enum StaticRoutingEnrichmentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueString("String");

  static StaticRoutingEnrichmentType fromValue(String value) => switch (value) {
    "String" => .valueString,
    _ => throw ArgumentError(
      'Unknown StaticRoutingEnrichmentType value: $value',
    ),
  };
}
