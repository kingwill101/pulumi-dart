import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of data mapping.
enum AnalyticsConnectorMappingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFhirToParquet("fhirToParquet");

  static AnalyticsConnectorMappingType fromValue(String value) =>
      switch (value) {
        "fhirToParquet" => .valueFhirToParquet,
        _ => throw ArgumentError(
          'Unknown AnalyticsConnectorMappingType value: $value',
        ),
      };
}
