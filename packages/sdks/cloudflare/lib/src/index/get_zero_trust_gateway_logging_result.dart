// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_gateway_logging_settings_by_rule_type.dart';

/// Result data returned by getZeroTrustGatewayLogging.
class const GetZeroTrustGatewayLoggingResult({
  /// Specify the Cloudflare account identifier.
  final String? accountId,

  /// Specify the Cloudflare account identifier.
  final String? id,

  /// Indicate whether to redact personally identifiable information from activity logging (PII fields include source IP, user email, user ID, device ID, URL, referrer, and user agent).
  final bool? redactPii,

  /// Configure logging settings for each rule type.
  final GetZeroTrustGatewayLoggingSettingsByRuleType? settingsByRuleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'id': ?id,
      'redactPii': ?redactPii,
      'settingsByRuleType': ?settingsByRuleType?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      redactPii: pulumi.decodeOptional(map['redactPii'], pulumi.decodeBool),
      settingsByRuleType: pulumi.decodeNullableObject(
        map['settingsByRuleType'],
        GetZeroTrustGatewayLoggingSettingsByRuleType.fromMap,
      ),
    );
  }
}
