// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MonitoringComponentConfig is cluster monitoring component configuration.
class const MonitoringComponentConfigResponseContainerV1beta1({
  /// Select components to collect metrics. An empty set would disable all monitoring.
  required final pulumi.Input<List<String>> enableComponents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableComponents': enableComponents};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableComponents: pulumi.decodeInput(
        map['enableComponents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
