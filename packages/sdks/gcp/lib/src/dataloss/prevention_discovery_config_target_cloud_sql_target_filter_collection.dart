// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_target_cloud_sql_target_filter_collection_include_regexes.dart';

class const PreventionDiscoveryConfigTargetCloudSqlTargetFilterCollection({
  /// A collection of regular expressions to match a resource against.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDiscoveryConfigTargetCloudSqlTargetFilterCollectionIncludeRegexes?
  >?
  includeRegexes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeRegexes':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigTargetCloudSqlTargetFilterCollectionIncludeRegexes,
            Map<String, dynamic>
          >(includeRegexes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeRegexes: pulumi.decodeOptionalObjectInput(
        map['includeRegexes'],
        PreventionDiscoveryConfigTargetCloudSqlTargetFilterCollectionIncludeRegexes
            .fromMap,
      ),
    );
  }
}
