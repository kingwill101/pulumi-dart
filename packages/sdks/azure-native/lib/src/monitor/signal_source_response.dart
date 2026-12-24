// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition_sli_response.dart';
import 'spatial_aggregation_response.dart';
import 'temporal_aggregation_response.dart';

/// Represents a signal source used in SLIs.
class const SignalSourceResponse({
  /// Filters applied to modify signal values.
  required final pulumi.Input<List<ConditionSliResponse>> filters,

  /// Name of the metric.
  required final pulumi.Input<String> metricName,

  /// Namespace of the metric.
  required final pulumi.Input<String> metricNamespace,

  /// Unique identifier for the signal source.
  required final pulumi.Input<String> signalSourceId,

  /// Managed identity for authenticating the signal source.
  required final pulumi.Input<String> sourceAmwAccountManagedIdentity,

  /// Resource ID of the source AMW account.
  required final pulumi.Input<String> sourceAmwAccountResourceId,

  /// Defines how measurements are aggregated across multiple time series.
  required final pulumi.Input<SpatialAggregationResponse> spatialAggregation,

  /// Defines how measurements are aggregated over a specific time window within the same time series.
  required final pulumi.Input<TemporalAggregationResponse> temporalAggregation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          pulumi.Input.mapInputValue<
            List<ConditionSliResponse>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  ConditionSliResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metricName': metricName,
      'metricNamespace': metricNamespace,
      'signalSourceId': signalSourceId,
      'sourceAmwAccountManagedIdentity': sourceAmwAccountManagedIdentity,
      'sourceAmwAccountResourceId': sourceAmwAccountResourceId,
      'spatialAggregation':
          pulumi.Input.mapInputValue<
            SpatialAggregationResponse,
            Map<String, dynamic>
          >(spatialAggregation, (value) => value.toMap()),
      'temporalAggregation':
          pulumi.Input.mapInputValue<
            TemporalAggregationResponse,
            Map<String, dynamic>
          >(temporalAggregation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, ConditionSliResponse.fromMap),
      ),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      metricNamespace: pulumi.decodeInput(
        map['metricNamespace'],
        pulumi.decodeString,
      ),
      signalSourceId: pulumi.decodeInput(
        map['signalSourceId'],
        pulumi.decodeString,
      ),
      sourceAmwAccountManagedIdentity: pulumi.decodeInput(
        map['sourceAmwAccountManagedIdentity'],
        pulumi.decodeString,
      ),
      sourceAmwAccountResourceId: pulumi.decodeInput(
        map['sourceAmwAccountResourceId'],
        pulumi.decodeString,
      ),
      spatialAggregation: pulumi.decodeObjectInput(
        map['spatialAggregation'],
        SpatialAggregationResponse.fromMap,
      ),
      temporalAggregation: pulumi.decodeObjectInput(
        map['temporalAggregation'],
        TemporalAggregationResponse.fromMap,
      ),
    );
  }
}
