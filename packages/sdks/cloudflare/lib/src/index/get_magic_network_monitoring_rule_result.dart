// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getMagicNetworkMonitoringRule.
class const GetMagicNetworkMonitoringRuleResult({
  final String? accountId,

  /// Toggle on if you would like Cloudflare to automatically advertise the IP Prefixes within the rule via Magic Transit when the rule is triggered. Only available for users of Magic Transit.
  final bool? automaticAdvertisement,

  /// The number of bits per second for the rule. When this value is exceeded for the set duration, an alert notification is sent. Minimum of 1 and no maximum.
  final double? bandwidthThreshold,

  /// The amount of time that the rule threshold must be exceeded to send an alert notification. The final value must be equivalent to one of the following 8 values ["1m","5m","10m","15m","20m","30m","45m","60m"].
  /// Available values: "1m", "5m", "10m", "15m", "20m", "30m", "45m", "60m".
  final String? duration,

  /// The id of the rule. Must be unique.
  final String? id,

  /// The name of the rule. Must be unique. Supports characters A-Z, a-z, 0-9, underscore (_), dash (-), period (.), and tilde (~). You can’t have a space in the rule name. Max 256 characters.
  final String? name,

  /// The number of packets per second for the rule. When this value is exceeded for the set duration, an alert notification is sent. Minimum of 1 and no maximum.
  final double? packetThreshold,

  /// Prefix match type to be applied for a prefix auto advertisement when using an advancedDdos rule.
  /// Available values: "exact", "subnet", "supernet".
  final String? prefixMatch,
  final List<String>? prefixes,

  /// The id of the rule. Must be unique.
  final String? ruleId,

  /// MNM rule type.
  /// Available values: "threshold", "zscore", "advancedDdos".
  final String? type,

  /// Level of sensitivity set for zscore rules.
  /// Available values: "low", "medium", "high".
  final String? zscoreSensitivity,

  /// Target of the zscore rule analysis.
  /// Available values: "bits", "packets".
  final String? zscoreTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'automaticAdvertisement': ?automaticAdvertisement,
      'bandwidthThreshold': ?bandwidthThreshold,
      'duration': ?duration,
      'id': ?id,
      'name': ?name,
      'packetThreshold': ?packetThreshold,
      'prefixMatch': ?prefixMatch,
      'prefixes': ?prefixes,
      'ruleId': ?ruleId,
      'type': ?type,
      'zscoreSensitivity': ?zscoreSensitivity,
      'zscoreTarget': ?zscoreTarget,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      automaticAdvertisement: pulumi.decodeOptional(
        map['automaticAdvertisement'],
        pulumi.decodeBool,
      ),
      bandwidthThreshold: pulumi.decodeOptional(
        map['bandwidthThreshold'],
        pulumi.decodeNumber,
      ),
      duration: pulumi.decodeOptional(map['duration'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      packetThreshold: pulumi.decodeOptional(
        map['packetThreshold'],
        pulumi.decodeNumber,
      ),
      prefixMatch: pulumi.decodeOptional(
        map['prefixMatch'],
        pulumi.decodeString,
      ),
      prefixes: pulumi.decodeOptional(
        map['prefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ruleId: pulumi.decodeOptional(map['ruleId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zscoreSensitivity: pulumi.decodeOptional(
        map['zscoreSensitivity'],
        pulumi.decodeString,
      ),
      zscoreTarget: pulumi.decodeOptional(
        map['zscoreTarget'],
        pulumi.decodeString,
      ),
    );
  }
}
