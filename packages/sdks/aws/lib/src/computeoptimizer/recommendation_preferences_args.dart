// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recommendation_preferences_external_metrics_preference.dart';
import 'recommendation_preferences_preferred_resource.dart';
import 'recommendation_preferences_scope.dart';
import 'recommendation_preferences_utilization_preference.dart';

/// {@template pulumi_computeoptimizer_recommendation_preferences_recommendation_preferences_args_doc}
/// The set of arguments for RecommendationPreferences.
/// {@endtemplate}
/// {@macro pulumi_computeoptimizer_recommendation_preferences_recommendation_preferences_args_doc}
class const RecommendationPreferencesArgs({
  /// The status of the enhanced infrastructure metrics recommendation preference. Valid values: `Active`, `Inactive`.
  final pulumi.Input<String?>? enhancedInfrastructureMetrics,

  /// The provider of the external metrics recommendation preference. See External Metrics Preference below.
  final pulumi.Input<RecommendationPreferencesExternalMetricsPreference?>?
  externalMetricsPreference,

  /// The status of the inferred workload types recommendation preference. Valid values: `Active`, `Inactive`.
  final pulumi.Input<String?>? inferredWorkloadTypes,

  /// The preference to control the number of days the utilization metrics of the AWS resource are analyzed. Valid values: `DAYS_14`, `DAYS_32`, `DAYS_93`.
  final pulumi.Input<String?>? lookBackPeriod,

  /// The preference to control which resource type values are considered when generating rightsizing recommendations. See Preferred Resources below.
  final pulumi.Input<List<RecommendationPreferencesPreferredResource>?>?
  preferredResources,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The target resource type of the recommendation preferences. Valid values: `Ec2Instance`, `AutoScalingGroup`, `RdsDBInstance`, `AuroraDBClusterStorage`.
  required final pulumi.Input<String> resourceType,

  /// The status of the savings estimation mode preference. Valid values: `AfterDiscounts`, `BeforeDiscounts`.
  final pulumi.Input<String?>? savingsEstimationMode,

  /// The scope of the recommendation preferences. See Scope below.
  required final pulumi.Input<RecommendationPreferencesScope> scope,

  /// The preference to control the resource’s CPU utilization threshold, CPU utilization headroom, and memory utilization headroom. See Utilization Preferences below.
  final pulumi.Input<List<RecommendationPreferencesUtilizationPreference>?>?
  utilizationPreferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enhancedInfrastructureMetrics': ?enhancedInfrastructureMetrics,
      'externalMetricsPreference':
          ?pulumi.Input.mapOptionalInputValue<
            RecommendationPreferencesExternalMetricsPreference,
            Map<String, dynamic>
          >(externalMetricsPreference, (value) => value.toMap()),
      'inferredWorkloadTypes': ?inferredWorkloadTypes,
      'lookBackPeriod': ?lookBackPeriod,
      'preferredResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecommendationPreferencesPreferredResource>,
            List<Map<String, dynamic>>
          >(
            preferredResources,
            (value) =>
                pulumi.Input.encodeList<
                  RecommendationPreferencesPreferredResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'resourceType': resourceType,
      'savingsEstimationMode': ?savingsEstimationMode,
      'scope':
          pulumi.Input.mapInputValue<
            RecommendationPreferencesScope,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
      'utilizationPreferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecommendationPreferencesUtilizationPreference>,
            List<Map<String, dynamic>>
          >(
            utilizationPreferences,
            (value) =>
                pulumi.Input.encodeList<
                  RecommendationPreferencesUtilizationPreference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enhancedInfrastructureMetrics: pulumi.decodeOptionalInput(
        map['enhancedInfrastructureMetrics'],
        pulumi.decodeString,
      ),
      externalMetricsPreference: pulumi.decodeOptionalObjectInput(
        map['externalMetricsPreference'],
        RecommendationPreferencesExternalMetricsPreference.fromMap,
      ),
      inferredWorkloadTypes: pulumi.decodeOptionalInput(
        map['inferredWorkloadTypes'],
        pulumi.decodeString,
      ),
      lookBackPeriod: pulumi.decodeOptionalInput(
        map['lookBackPeriod'],
        pulumi.decodeString,
      ),
      preferredResources: pulumi.decodeOptionalInput(
        map['preferredResources'],
        (value) => pulumi.decodeObjectList(
          value,
          RecommendationPreferencesPreferredResource.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      savingsEstimationMode: pulumi.decodeOptionalInput(
        map['savingsEstimationMode'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeObjectInput(
        map['scope'],
        RecommendationPreferencesScope.fromMap,
      ),
      utilizationPreferences: pulumi.decodeOptionalInput(
        map['utilizationPreferences'],
        (value) => pulumi.decodeObjectList(
          value,
          RecommendationPreferencesUtilizationPreference.fromMap,
        ),
      ),
    );
  }
}
