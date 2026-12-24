import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of data source.
enum AnalyticsConnectorDataSourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFhirservice("fhirservice");

  static AnalyticsConnectorDataSourceType fromValue(String value) =>
      switch (value) {
        "fhirservice" => .valueFhirservice,
        _ => throw ArgumentError(
          'Unknown AnalyticsConnectorDataSourceType value: $value',
        ),
      };
}
