// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration of a specific billing destination (Currently only support bill against consumer project).
class const BillingDestinationResponse({
  /// Names of the metrics to report to this billing destination. Each name must be defined in Service.metrics section.
  required final pulumi.Input<List<String>> metrics,

  /// The monitored resource type. The type must be defined in Service.monitored_resources section.
  required final pulumi.Input<String> monitoredResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metrics': metrics,
      'monitoredResource': monitoredResource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metrics: pulumi.decodeInput(
        map['metrics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      monitoredResource: pulumi.decodeInput(
        map['monitoredResource'],
        pulumi.decodeString,
      ),
    );
  }
}
