// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// QueryInsights Instance specific configuration.
class const QueryInsightsInstanceConfigAlloydbV1alpha({
  /// Number of query execution plans captured by Insights per minute for all queries combined. The default value is 5. Any integer between 0 and 20 is considered valid.
  final pulumi.Input<int?>? queryPlansPerMinute,

  /// Query string length. The default value is 1024. Any integer between 256 and 4500 is considered valid.
  final pulumi.Input<int?>? queryStringLength,

  /// Record application tags for an instance. This flag is turned "on" by default.
  final pulumi.Input<bool?>? recordApplicationTags,

  /// Record client address for an instance. Client address is PII information. This flag is turned "on" by default.
  final pulumi.Input<bool?>? recordClientAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryPlansPerMinute': ?queryPlansPerMinute,
      'queryStringLength': ?queryStringLength,
      'recordApplicationTags': ?recordApplicationTags,
      'recordClientAddress': ?recordClientAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
