// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_collection_rule_data_sources_prometheus_forwarder_label_include_filter.dart';

class const DataCollectionRuleDataSourcesPrometheusForwarder({
  /// One or more `labelIncludeFilter` blocks as defined above.
  final pulumi.Input<
    List<DataCollectionRuleDataSourcesPrometheusForwarderLabelIncludeFilter>?
  >?
  labelIncludeFilters,

  /// The name which should be used for this data source. This name should be unique across all data sources regardless of type within the Data Collection Rule.
  required final pulumi.Input<String> name,

  /// Specifies a list of streams that this data source will be sent to. A stream indicates what schema will be used for this data and usually what table in Log Analytics the data will be sent to. Possible value is `Microsoft-PrometheusMetrics`.
  required final pulumi.Input<List<String>> streams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labelIncludeFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataCollectionRuleDataSourcesPrometheusForwarderLabelIncludeFilter
            >,
            List<Map<String, dynamic>>
          >(
            labelIncludeFilters,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleDataSourcesPrometheusForwarderLabelIncludeFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'streams': streams,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelIncludeFilters: pulumi.decodeOptionalInput(
        map['labelIncludeFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          DataCollectionRuleDataSourcesPrometheusForwarderLabelIncludeFilter
              .fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      streams: pulumi.decodeInput(
        map['streams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
