// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseInstanceSettingsInsightsConfig({
  /// True if Enhanced Query Insights feature is enabled.
  final pulumi.Input<bool?>? enhancedQueryInsightsEnabled,

  /// True if Query Insights feature is enabled.
  final pulumi.Input<bool?>? queryInsightsEnabled,

  /// Number of query execution plans captured by Insights per minute for all queries combined. Between 0 and 20. Default to 5.
  final pulumi.Input<int?>? queryPlansPerMinute,

  /// Maximum query length stored in bytes. Between 256 and 4500. Default to 1024. Higher query lengths are more useful for analytical queries, but they also require more memory. Changing the query length requires you to restart the instance. You can still add tags to queries that exceed the length limit.
  final pulumi.Input<int?>? queryStringLength,

  /// True if Query Insights will record application tags from query when enabled.
  final pulumi.Input<bool?>? recordApplicationTags,

  /// True if Query Insights will record client address when enabled.
  final pulumi.Input<bool?>? recordClientAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enhancedQueryInsightsEnabled': ?enhancedQueryInsightsEnabled,
      'queryInsightsEnabled': ?queryInsightsEnabled,
      'queryPlansPerMinute': ?queryPlansPerMinute,
      'queryStringLength': ?queryStringLength,
      'recordApplicationTags': ?recordApplicationTags,
      'recordClientAddress': ?recordClientAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enhancedQueryInsightsEnabled: pulumi.decodeOptionalInput(
        map['enhancedQueryInsightsEnabled'],
        pulumi.decodeBool,
      ),
      queryInsightsEnabled: pulumi.decodeOptionalInput(
        map['queryInsightsEnabled'],
        pulumi.decodeBool,
      ),
      queryPlansPerMinute: pulumi.decodeOptionalInput(
        map['queryPlansPerMinute'],
        pulumi.decodeInt,
      ),
      queryStringLength: pulumi.decodeOptionalInput(
        map['queryStringLength'],
        pulumi.decodeInt,
      ),
      recordApplicationTags: pulumi.decodeOptionalInput(
        map['recordApplicationTags'],
        pulumi.decodeBool,
      ),
      recordClientAddress: pulumi.decodeOptionalInput(
        map['recordClientAddress'],
        pulumi.decodeBool,
      ),
    );
  }
}
