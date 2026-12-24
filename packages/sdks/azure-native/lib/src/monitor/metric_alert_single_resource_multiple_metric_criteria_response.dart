// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_criteria_response.dart';

/// Specifies the metric alert criteria for a single resource that has multiple metric criteria.
class const MetricAlertSingleResourceMultipleMetricCriteriaResponse({
  /// The list of metric criteria for this 'all of' operation.
  final pulumi.Input<List<MetricCriteriaResponse>?>? allOf,

  /// specifies the type of the alert criteria.
  /// Expected value is 'Microsoft.Azure.Monitor.SingleResourceMultipleMetricCriteria'.
  required final pulumi.Input<String> odataType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allOf':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetricCriteriaResponse>,
            List<Map<String, dynamic>>
          >(
            allOf,
            (value) =>
                pulumi.Input.encodeList<
                  MetricCriteriaResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'odataType': odataType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allOf: pulumi.decodeOptionalInput(
        map['allOf'],
        (value) =>
            pulumi.decodeObjectList(value, MetricCriteriaResponse.fromMap),
      ),
      odataType: pulumi.decodeInput(map['odataType'], pulumi.decodeString),
    );
  }
}
