// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_predictive_scaling_policy_configuration_metric_specification_customized_load_metric_specification_metric_data_query.dart';

class const PolicyPredictiveScalingPolicyConfigurationMetricSpecificationCustomizedLoadMetricSpecification({
  /// One or more metric data queries to provide data points for a metric specification. See `predictive_scaling_policy_configuration.metric_specification.customized_scaling_metric_specification.metric_data_query` Block for details.
  required final pulumi.Input<
    List<
      PolicyPredictiveScalingPolicyConfigurationMetricSpecificationCustomizedLoadMetricSpecificationMetricDataQuery
    >
  >
  metricDataQueries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricDataQueries':
          pulumi.Input.mapInputValue<
            List<
              PolicyPredictiveScalingPolicyConfigurationMetricSpecificationCustomizedLoadMetricSpecificationMetricDataQuery
            >,
            List<Map<String, dynamic>>
          >(
            metricDataQueries,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyPredictiveScalingPolicyConfigurationMetricSpecificationCustomizedLoadMetricSpecificationMetricDataQuery,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricDataQueries: pulumi.decodeInput(
        map['metricDataQueries'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyPredictiveScalingPolicyConfigurationMetricSpecificationCustomizedLoadMetricSpecificationMetricDataQuery
              .fromMap,
        ),
      ),
    );
  }
}
