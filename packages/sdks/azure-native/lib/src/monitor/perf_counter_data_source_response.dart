// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of which performance counters will be collected and how they will be collected by this data collection rule.
/// Collected from both Windows and Linux machines where the counter is present.
class const PerfCounterDataSourceResponse({
  /// A list of specifier names of the performance counters you want to collect.
  /// Use a wildcard (*) to collect a counter for all instances.
  /// To get a list of performance counters on Windows, run the command 'typeperf'.
  final pulumi.Input<List<String>?>? counterSpecifiers,

  /// A friendly name for the data source.
  /// This name should be unique across all data sources (regardless of type) within the data collection rule.
  final pulumi.Input<String?>? name,

  /// The number of seconds between consecutive counter measurements (samples).
  final pulumi.Input<int?>? samplingFrequencyInSeconds,

  /// List of streams that this data source will be sent to.
  /// A stream indicates what schema will be used for this data and usually what table in Log Analytics the data will be sent to.
  final pulumi.Input<List<String>?>? streams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'counterSpecifiers': ?counterSpecifiers,
      'name': ?name,
      'samplingFrequencyInSeconds': ?samplingFrequencyInSeconds,
      'streams': ?streams,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      counterSpecifiers: pulumi.decodeOptionalInput(
        map['counterSpecifiers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      samplingFrequencyInSeconds: pulumi.decodeOptionalInput(
        map['samplingFrequencyInSeconds'],
        pulumi.decodeInt,
      ),
      streams: pulumi.decodeOptionalInput(
        map['streams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
