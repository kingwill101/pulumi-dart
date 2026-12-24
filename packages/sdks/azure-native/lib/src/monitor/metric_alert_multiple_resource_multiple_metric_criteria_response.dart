// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the metric alert criteria for multiple resource that has multiple metric criteria.
class const MetricAlertMultipleResourceMultipleMetricCriteriaResponse({
  /// the list of multiple metric criteria for this 'all of' operation.
  final pulumi.Input<List<dynamic>?>? allOf,

  /// specifies the type of the alert criteria.
  /// Expected value is 'Microsoft.Azure.Monitor.MultipleResourceMultipleMetricCriteria'.
  required final pulumi.Input<String> odataType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allOf': ?allOf, 'odataType': odataType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allOf: pulumi.decodeOptionalInput(
        map['allOf'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      odataType: pulumi.decodeInput(map['odataType'], pulumi.decodeString),
    );
  }
}
