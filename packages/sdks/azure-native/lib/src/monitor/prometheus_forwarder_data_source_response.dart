// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Prometheus metrics forwarding configuration.
class const PrometheusForwarderDataSourceResponse({
  /// The list of label inclusion filters in the form of label "name-value" pairs.
  /// Currently only one label is supported: 'microsoft_metrics_include_label'.
  /// Label values are matched case-insensitively.
  final pulumi.Input<Map<String, String>?>? labelIncludeFilter,

  /// A friendly name for the data source.
  /// This name should be unique across all data sources (regardless of type) within the data collection rule.
  final pulumi.Input<String?>? name,

  /// List of streams that this data source will be sent to.
  final pulumi.Input<List<String>?>? streams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labelIncludeFilter': ?labelIncludeFilter,
      'name': ?name,
      'streams': ?streams,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelIncludeFilter: pulumi.decodeOptionalInput(
        map['labelIncludeFilter'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      streams: pulumi.decodeOptionalInput(
        map['streams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
