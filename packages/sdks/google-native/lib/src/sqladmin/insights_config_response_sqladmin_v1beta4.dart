// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Insights configuration. This specifies when Cloud SQL Insights feature is enabled and optional configuration.
class const InsightsConfigResponseSqladminV1beta4({
  /// Whether Query Insights feature is enabled.
  required final pulumi.Input<bool> queryInsightsEnabled,

  /// Number of query execution plans captured by Insights per minute for all queries combined. Default is 5.
  required final pulumi.Input<int> queryPlansPerMinute,

  /// Maximum query length stored in bytes. Default value: 1024 bytes. Range: 256-4500 bytes. Query length more than this field value will be truncated to this value. When unset, query length will be the default value. Changing query length will restart the database.
  required final pulumi.Input<int> queryStringLength,

  /// Whether Query Insights will record application tags from query when enabled.
  required final pulumi.Input<bool> recordApplicationTags,

  /// Whether Query Insights will record client address when enabled.
  required final pulumi.Input<bool> recordClientAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryInsightsEnabled': queryInsightsEnabled,
      'queryPlansPerMinute': queryPlansPerMinute,
      'queryStringLength': queryStringLength,
      'recordApplicationTags': recordApplicationTags,
      'recordClientAddress': recordClientAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
