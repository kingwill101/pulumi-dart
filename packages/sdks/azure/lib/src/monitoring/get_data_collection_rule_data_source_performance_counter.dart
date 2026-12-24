// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataCollectionRuleDataSourcePerformanceCounter({
  /// Specifies a list of specifier names of the performance counters you want to collect. Use a wildcard `*` to collect counters for all instances. To get a list of performance counters on Windows, run the command `typeperf`.
  required final pulumi.Input<List<String>> counterSpecifiers,

  /// Specifies the name of the Data Collection Rule.
  required final pulumi.Input<String> name,

  /// The number of seconds between consecutive counter measurements (samples). The value should be integer between `1` and `1800` inclusive.
  required final pulumi.Input<int> samplingFrequencyInSeconds,

  /// Specifies a list of streams that this data source will be sent to. A stream indicates what schema will be used for this data and usually what table in Log Analytics the data will be sent to.
  required final pulumi.Input<List<String>> streams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'counterSpecifiers': counterSpecifiers,
      'name': name,
      'samplingFrequencyInSeconds': samplingFrequencyInSeconds,
      'streams': streams,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      counterSpecifiers: pulumi.decodeInput(
        map['counterSpecifiers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      samplingFrequencyInSeconds: pulumi.decodeInput(
        map['samplingFrequencyInSeconds'],
        pulumi.decodeInt,
      ),
      streams: pulumi.decodeInput(
        map['streams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
