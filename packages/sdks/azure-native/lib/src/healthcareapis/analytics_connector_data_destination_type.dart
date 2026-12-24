import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of data destination.
enum AnalyticsConnectorDataDestinationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDatalake("datalake");

  static AnalyticsConnectorDataDestinationType fromValue(String value) =>
      switch (value) {
        "datalake" => .valueDatalake,
        _ => throw ArgumentError(
          'Unknown AnalyticsConnectorDataDestinationType value: $value',
        ),
      };
}
