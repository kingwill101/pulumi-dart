// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_counter_response.dart';

/// The metric counter set
class const MetricCounterSetResponse({
  /// The counters that should be collected in this set.
  required final pulumi.Input<List<MetricCounterResponse>> counters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'counters':
          pulumi.Input.mapInputValue<
            List<MetricCounterResponse>,
            List<Map<String, dynamic>>
          >(
            counters,
            (value) =>
                pulumi.Input.encodeList<
                  MetricCounterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      counters: pulumi.decodeInput(
        map['counters'],
        (value) =>
            pulumi.decodeObjectList(value, MetricCounterResponse.fromMap),
      ),
    );
  }
}
