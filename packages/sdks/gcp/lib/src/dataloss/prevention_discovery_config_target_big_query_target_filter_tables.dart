// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_target_big_query_target_filter_tables_include_regexes.dart';

class const PreventionDiscoveryConfigTargetBigQueryTargetFilterTables({
  /// A collection of regular expressions to match a BQ table against.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDiscoveryConfigTargetBigQueryTargetFilterTablesIncludeRegexes?
  >?
  includeRegexes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeRegexes':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigTargetBigQueryTargetFilterTablesIncludeRegexes,
            Map<String, dynamic>
          >(includeRegexes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeRegexes: pulumi.decodeOptionalObjectInput(
        map['includeRegexes'],
        PreventionDiscoveryConfigTargetBigQueryTargetFilterTablesIncludeRegexes
            .fromMap,
      ),
    );
  }
}
