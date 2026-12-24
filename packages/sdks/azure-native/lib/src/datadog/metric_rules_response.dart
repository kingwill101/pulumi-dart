// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filtering_tag_response.dart';

/// Set of rules for sending metrics for the Monitor resource.
class const MetricRulesResponse({
  /// List of filtering tags to be used for capturing metrics. If empty, all resources will be captured. If only Exclude action is specified, the rules will apply to the list of all available resources. If Include actions are specified, the rules will only include resources with the associated tags.
  final pulumi.Input<List<FilteringTagResponse>?>? filteringTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filteringTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<FilteringTagResponse>,
            List<Map<String, dynamic>>
          >(
            filteringTags,
            (value) =>
                pulumi.Input.encodeList<
                  FilteringTagResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filteringTags: pulumi.decodeOptionalInput(
        map['filteringTags'],
        (value) => pulumi.decodeObjectList(value, FilteringTagResponse.fromMap),
      ),
    );
  }
}
