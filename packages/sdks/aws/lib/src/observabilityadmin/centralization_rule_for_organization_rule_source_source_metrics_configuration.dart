// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CentralizationRuleForOrganizationRuleSourceSourceMetricsConfiguration({
  /// Filter expression that selects which source metrics to centralize. Currently, only `*` (all metrics) is supported.
  required final pulumi.Input<String> metricsSelectionCriteria,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricsSelectionCriteria': metricsSelectionCriteria,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricsSelectionCriteria: pulumi.decodeInput(
        map['metricsSelectionCriteria'],
        pulumi.decodeString,
      ),
    );
  }
}
