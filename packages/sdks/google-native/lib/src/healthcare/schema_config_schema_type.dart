import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the output schema type. Schema type is required.
enum SchemaConfigSchemaType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  schemaTypeUnspecified("SCHEMA_TYPE_UNSPECIFIED"),
  analytics("ANALYTICS"),
  analyticsV2("ANALYTICS_V2");

  static SchemaConfigSchemaType fromValue(String value) => switch (value) {
    "SCHEMA_TYPE_UNSPECIFIED" => .schemaTypeUnspecified,
    "ANALYTICS" => .analytics,
    "ANALYTICS_V2" => .analyticsV2,
    _ => throw ArgumentError('Unknown SchemaConfigSchemaType value: $value'),
  };
}
