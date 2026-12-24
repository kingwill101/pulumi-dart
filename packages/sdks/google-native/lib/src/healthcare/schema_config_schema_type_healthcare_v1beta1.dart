import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the output schema type. Schema type is required.
enum SchemaConfigSchemaTypeHealthcareV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  schemaTypeUnspecified("SCHEMA_TYPE_UNSPECIFIED"),
  lossless("LOSSLESS"),
  analytics("ANALYTICS"),
  analyticsV2("ANALYTICS_V2");

  static SchemaConfigSchemaTypeHealthcareV1beta1 fromValue(String value) =>
      switch (value) {
        "SCHEMA_TYPE_UNSPECIFIED" => .schemaTypeUnspecified,
        "LOSSLESS" => .lossless,
        "ANALYTICS" => .analytics,
        "ANALYTICS_V2" => .analyticsV2,
        _ => throw ArgumentError(
          'Unknown SchemaConfigSchemaTypeHealthcareV1beta1 value: $value',
        ),
      };
}
