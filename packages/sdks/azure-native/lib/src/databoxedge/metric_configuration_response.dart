// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_counter_set_response.dart';

/// Metric configuration.
class const MetricConfigurationResponse({
  /// Host name for the IoT hub associated to the device.
  required final pulumi.Input<List<MetricCounterSetResponse>> counterSets,

  /// The MDM account to which the counters should be pushed.
  final pulumi.Input<String?>? mdmAccount,

  /// The MDM namespace to which the counters should be pushed. This is required if MDMAccount is specified
  final pulumi.Input<String?>? metricNameSpace,

  /// The Resource ID on which the metrics should be pushed.
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'counterSets':
          pulumi.Input.mapInputValue<
            List<MetricCounterSetResponse>,
            List<Map<String, dynamic>>
          >(
            counterSets,
            (value) =>
                pulumi.Input.encodeList<
                  MetricCounterSetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mdmAccount': ?mdmAccount,
      'metricNameSpace': ?metricNameSpace,
      'resourceId': resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      counterSets: pulumi.decodeInput(
        map['counterSets'],
        (value) =>
            pulumi.decodeObjectList(value, MetricCounterSetResponse.fromMap),
      ),
      mdmAccount: pulumi.decodeOptionalInput(
        map['mdmAccount'],
        pulumi.decodeString,
      ),
      metricNameSpace: pulumi.decodeOptionalInput(
        map['metricNameSpace'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
