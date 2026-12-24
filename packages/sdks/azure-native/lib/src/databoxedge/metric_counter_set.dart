// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_counter.dart';

/// The metric counter set
class const MetricCounterSet({
  /// The counters that should be collected in this set.
  required final pulumi.Input<List<MetricCounter>> counters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'counters':
          pulumi.Input.mapInputValue<
            List<MetricCounter>,
            List<Map<String, dynamic>>
          >(
            counters,
            (value) =>
                pulumi.Input.encodeList<MetricCounter, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      counters: pulumi.decodeInput(
        map['counters'],
        (value) => pulumi.decodeObjectList(value, MetricCounter.fromMap),
      ),
    );
  }
}
