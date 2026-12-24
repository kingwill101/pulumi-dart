// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration of a specific billing destination (Currently only support bill against consumer project).
class const BillingDestination({
  /// Names of the metrics to report to this billing destination. Each name must be defined in Service.metrics section.
  final pulumi.Input<List<String>?>? metrics,

  /// The monitored resource type. The type must be defined in Service.monitored_resources section.
  final pulumi.Input<String?>? monitoredResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metrics': ?metrics,
      'monitoredResource': ?monitoredResource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metrics: pulumi.decodeOptionalInput(
        map['metrics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      monitoredResource: pulumi.decodeOptionalInput(
        map['monitoredResource'],
        pulumi.decodeString,
      ),
    );
  }
}
