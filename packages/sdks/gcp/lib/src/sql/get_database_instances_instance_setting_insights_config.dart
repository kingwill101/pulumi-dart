// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseInstancesInstanceSettingInsightsConfig({
  /// True if Enhanced Query Insights feature is enabled.
  required final pulumi.Input<bool> enhancedQueryInsightsEnabled,

  /// True if Query Insights feature is enabled.
  required final pulumi.Input<bool> queryInsightsEnabled,

  /// Number of query execution plans captured by Insights per minute for all queries combined. Between 0 and 20. Default to 5. For Enterprise Plus instances, from 0 to 200.
  required final pulumi.Input<int> queryPlansPerMinute,

  /// Maximum query length stored in bytes. Between 256 and 4500. Default to 1024. For Enterprise Plus instances, from 1024 to 100000.
  required final pulumi.Input<int> queryStringLength,

  /// True if Query Insights will record application tags from query when enabled.
  required final pulumi.Input<bool> recordApplicationTags,

  /// True if Query Insights will record client address when enabled.
  required final pulumi.Input<bool> recordClientAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enhancedQueryInsightsEnabled': enhancedQueryInsightsEnabled,
      'queryInsightsEnabled': queryInsightsEnabled,
      'queryPlansPerMinute': queryPlansPerMinute,
      'queryStringLength': queryStringLength,
      'recordApplicationTags': recordApplicationTags,
      'recordClientAddress': recordClientAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enhancedQueryInsightsEnabled: pulumi.decodeInput(
        map['enhancedQueryInsightsEnabled'],
        pulumi.decodeBool,
      ),
      queryInsightsEnabled: pulumi.decodeInput(
        map['queryInsightsEnabled'],
        pulumi.decodeBool,
      ),
      queryPlansPerMinute: pulumi.decodeInput(
        map['queryPlansPerMinute'],
        pulumi.decodeInt,
      ),
      queryStringLength: pulumi.decodeInput(
        map['queryStringLength'],
        pulumi.decodeInt,
      ),
      recordApplicationTags: pulumi.decodeInput(
        map['recordApplicationTags'],
        pulumi.decodeBool,
      ),
      recordClientAddress: pulumi.decodeInput(
        map['recordClientAddress'],
        pulumi.decodeBool,
      ),
    );
  }
}
