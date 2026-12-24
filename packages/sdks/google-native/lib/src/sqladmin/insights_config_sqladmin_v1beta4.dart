// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Insights configuration. This specifies when Cloud SQL Insights feature is enabled and optional configuration.
class const InsightsConfigSqladminV1beta4({
  /// Whether Query Insights feature is enabled.
  final pulumi.Input<bool?>? queryInsightsEnabled,

  /// Number of query execution plans captured by Insights per minute for all queries combined. Default is 5.
  final pulumi.Input<int?>? queryPlansPerMinute,

  /// Maximum query length stored in bytes. Default value: 1024 bytes. Range: 256-4500 bytes. Query length more than this field value will be truncated to this value. When unset, query length will be the default value. Changing query length will restart the database.
  final pulumi.Input<int?>? queryStringLength,

  /// Whether Query Insights will record application tags from query when enabled.
  final pulumi.Input<bool?>? recordApplicationTags,

  /// Whether Query Insights will record client address when enabled.
  final pulumi.Input<bool?>? recordClientAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryInsightsEnabled': ?queryInsightsEnabled,
      'queryPlansPerMinute': ?queryPlansPerMinute,
      'queryStringLength': ?queryStringLength,
      'recordApplicationTags': ?recordApplicationTags,
      'recordClientAddress': ?recordClientAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
