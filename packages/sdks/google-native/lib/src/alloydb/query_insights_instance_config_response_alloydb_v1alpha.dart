// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// QueryInsights Instance specific configuration.
class const QueryInsightsInstanceConfigResponseAlloydbV1alpha({
  /// Number of query execution plans captured by Insights per minute for all queries combined. The default value is 5. Any integer between 0 and 20 is considered valid.
  required final pulumi.Input<int> queryPlansPerMinute,

  /// Query string length. The default value is 1024. Any integer between 256 and 4500 is considered valid.
  required final pulumi.Input<int> queryStringLength,

  /// Record application tags for an instance. This flag is turned "on" by default.
  required final pulumi.Input<bool> recordApplicationTags,

  /// Record client address for an instance. Client address is PII information. This flag is turned "on" by default.
  required final pulumi.Input<bool> recordClientAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryPlansPerMinute': queryPlansPerMinute,
      'queryStringLength': queryStringLength,
      'recordApplicationTags': recordApplicationTags,
      'recordClientAddress': recordClientAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
