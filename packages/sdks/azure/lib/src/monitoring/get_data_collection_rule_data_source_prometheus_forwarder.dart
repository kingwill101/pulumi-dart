// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_collection_rule_data_source_prometheus_forwarder_label_include_filter.dart';

class const GetDataCollectionRuleDataSourcePrometheusForwarder({
  /// One or more `labelIncludeFilter` blocks as defined above.
  required final pulumi.Input<
    List<GetDataCollectionRuleDataSourcePrometheusForwarderLabelIncludeFilter>
  >
  labelIncludeFilters,

  /// Specifies the name of the Data Collection Rule.
  required final pulumi.Input<String> name,

  /// Specifies a list of streams that this data source will be sent to. A stream indicates what schema will be used for this data and usually what table in Log Analytics the data will be sent to.
  required final pulumi.Input<List<String>> streams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labelIncludeFilters':
          pulumi.Input.mapInputValue<
            List<
              GetDataCollectionRuleDataSourcePrometheusForwarderLabelIncludeFilter
            >,
            List<Map<String, dynamic>>
          >(
            labelIncludeFilters,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDataSourcePrometheusForwarderLabelIncludeFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'streams': streams,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelIncludeFilters: pulumi.decodeInput(
        map['labelIncludeFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDataSourcePrometheusForwarderLabelIncludeFilter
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
