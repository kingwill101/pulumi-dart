import 'package:pulumi/pulumi.dart' as pulumi;

/// specifies the type of the alert criteria.
enum Odatatype(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoftAzureMonitorSingleResourceMultipleMetricCriteria(
    "Microsoft.Azure.Monitor.SingleResourceMultipleMetricCriteria",
  ),
  valueMicrosoftAzureMonitorMultipleResourceMultipleMetricCriteria(
    "Microsoft.Azure.Monitor.MultipleResourceMultipleMetricCriteria",
  ),
  valueMicrosoftAzureMonitorWebtestLocationAvailabilityCriteria(
    "Microsoft.Azure.Monitor.WebtestLocationAvailabilityCriteria",
  );

  static Odatatype fromValue(String value) => switch (value) {
    "Microsoft.Azure.Monitor.SingleResourceMultipleMetricCriteria" =>
      .valueMicrosoftAzureMonitorSingleResourceMultipleMetricCriteria,
    "Microsoft.Azure.Monitor.MultipleResourceMultipleMetricCriteria" =>
      .valueMicrosoftAzureMonitorMultipleResourceMultipleMetricCriteria,
    "Microsoft.Azure.Monitor.WebtestLocationAvailabilityCriteria" =>
      .valueMicrosoftAzureMonitorWebtestLocationAvailabilityCriteria,
    _ => throw ArgumentError('Unknown Odatatype value: $value'),
  };
}
