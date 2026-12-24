// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_predictive_scaling_policy_configuration_metric_specification_customized_capacity_metric_specification.dart';
import 'policy_predictive_scaling_policy_configuration_metric_specification_customized_load_metric_specification.dart';
import 'policy_predictive_scaling_policy_configuration_metric_specification_customized_scaling_metric_specification.dart';
import 'policy_predictive_scaling_policy_configuration_metric_specification_predefined_load_metric_specification.dart';
import 'policy_predictive_scaling_policy_configuration_metric_specification_predefined_metric_pair_specification.dart';
import 'policy_predictive_scaling_policy_configuration_metric_specification_predefined_scaling_metric_specification.dart';

class const PolicyPredictiveScalingPolicyConfigurationMetricSpecification({
  /// Customized capacity metric specification. See `predictive_scaling_policy_configuration.metric_specification.customized_capacity_metric_specification` Block for details.
  final pulumi.Input<
    PolicyPredictiveScalingPolicyConfigurationMetricSpecificationCustomizedCapacityMetricSpecification?
  >?
  customizedCapacityMetricSpecification,

  /// Customized load metric specification. See `predictive_scaling_policy_configuration.metric_specification.customized_load_metric_specification` Block for details.
  final pulumi.Input<
    PolicyPredictiveScalingPolicyConfigurationMetricSpecificationCustomizedLoadMetricSpecification?
  >?
  customizedLoadMetricSpecification,

  /// Customized scaling metric specification. See `predictive_scaling_policy_configuration.metric_specification.customized_scaling_metric_specification` Block for details.
  final pulumi.Input<
    PolicyPredictiveScalingPolicyConfigurationMetricSpecificationCustomizedScalingMetricSpecification?
  >?
  customizedScalingMetricSpecification,

  /// Predefined load metric specification. See `predictive_scaling_policy_configuration.metric_specification.predefined_load_metric_specification` Block for details.
  final pulumi.Input<
    PolicyPredictiveScalingPolicyConfigurationMetricSpecificationPredefinedLoadMetricSpecification?
  >?
  predefinedLoadMetricSpecification,

  /// Predefined metric pair specification that determines the appropriate scaling metric and load metric to use. See `predictive_scaling_policy_configuration.metric_specification.predefined_metric_pair_specification` Block for details.
  final pulumi.Input<
    PolicyPredictiveScalingPolicyConfigurationMetricSpecificationPredefinedMetricPairSpecification?
  >?
  predefinedMetricPairSpecification,

  /// Predefined scaling metric specification. See `predictive_scaling_policy_configuration.metric_specification.predefined_scaling_metric_specification` Block for details.
  final pulumi.Input<
    PolicyPredictiveScalingPolicyConfigurationMetricSpecificationPredefinedScalingMetricSpecification?
  >?
  predefinedScalingMetricSpecification,
  required final pulumi.Input<String> targetValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customizedCapacityMetricSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyPredictiveScalingPolicyConfigurationMetricSpecificationCustomizedCapacityMetricSpecification,
            Map<String, dynamic>
          >(customizedCapacityMetricSpecification, (value) => value.toMap()),
      'customizedLoadMetricSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyPredictiveScalingPolicyConfigurationMetricSpecificationCustomizedLoadMetricSpecification,
            Map<String, dynamic>
          >(customizedLoadMetricSpecification, (value) => value.toMap()),
      'customizedScalingMetricSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyPredictiveScalingPolicyConfigurationMetricSpecificationCustomizedScalingMetricSpecification,
            Map<String, dynamic>
          >(customizedScalingMetricSpecification, (value) => value.toMap()),
      'predefinedLoadMetricSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyPredictiveScalingPolicyConfigurationMetricSpecificationPredefinedLoadMetricSpecification,
            Map<String, dynamic>
          >(predefinedLoadMetricSpecification, (value) => value.toMap()),
      'predefinedMetricPairSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyPredictiveScalingPolicyConfigurationMetricSpecificationPredefinedMetricPairSpecification,
            Map<String, dynamic>
          >(predefinedMetricPairSpecification, (value) => value.toMap()),
      'predefinedScalingMetricSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyPredictiveScalingPolicyConfigurationMetricSpecificationPredefinedScalingMetricSpecification,
            Map<String, dynamic>
          >(predefinedScalingMetricSpecification, (value) => value.toMap()),
      'targetValue': targetValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customizedCapacityMetricSpecification: pulumi.decodeOptionalObjectInput(
        map['customizedCapacityMetricSpecification'],
        PolicyPredictiveScalingPolicyConfigurationMetricSpecificationCustomizedCapacityMetricSpecification
            .fromMap,
      ),
      customizedLoadMetricSpecification: pulumi.decodeOptionalObjectInput(
        map['customizedLoadMetricSpecification'],
        PolicyPredictiveScalingPolicyConfigurationMetricSpecificationCustomizedLoadMetricSpecification
            .fromMap,
      ),
      customizedScalingMetricSpecification: pulumi.decodeOptionalObjectInput(
        map['customizedScalingMetricSpecification'],
        PolicyPredictiveScalingPolicyConfigurationMetricSpecificationCustomizedScalingMetricSpecification
            .fromMap,
      ),
      predefinedLoadMetricSpecification: pulumi.decodeOptionalObjectInput(
        map['predefinedLoadMetricSpecification'],
        PolicyPredictiveScalingPolicyConfigurationMetricSpecificationPredefinedLoadMetricSpecification
            .fromMap,
      ),
      predefinedMetricPairSpecification: pulumi.decodeOptionalObjectInput(
        map['predefinedMetricPairSpecification'],
        PolicyPredictiveScalingPolicyConfigurationMetricSpecificationPredefinedMetricPairSpecification
            .fromMap,
      ),
      predefinedScalingMetricSpecification: pulumi.decodeOptionalObjectInput(
        map['predefinedScalingMetricSpecification'],
        PolicyPredictiveScalingPolicyConfigurationMetricSpecificationPredefinedScalingMetricSpecification
            .fromMap,
      ),
      targetValue: pulumi.decodeInput(map['targetValue'], pulumi.decodeString),
    );
  }
}
