// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_target_cloud_sql_target_filter_collection_include_regexes_pattern.dart';

class const PreventionDiscoveryConfigTargetCloudSqlTargetFilterCollectionIncludeRegexes({
  /// The group of regular expression patterns to match against one or more resources. Maximum of 100 entries. The sum of all lengths of regular expressions can't exceed 10 KiB.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      PreventionDiscoveryConfigTargetCloudSqlTargetFilterCollectionIncludeRegexesPattern
    >?
  >?
  patterns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'patterns':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PreventionDiscoveryConfigTargetCloudSqlTargetFilterCollectionIncludeRegexesPattern
            >,
            List<Map<String, dynamic>>
          >(
            patterns,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionDiscoveryConfigTargetCloudSqlTargetFilterCollectionIncludeRegexesPattern,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      patterns: pulumi.decodeOptionalInput(
        map['patterns'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionDiscoveryConfigTargetCloudSqlTargetFilterCollectionIncludeRegexesPattern
              .fromMap,
        ),
      ),
    );
  }
}
