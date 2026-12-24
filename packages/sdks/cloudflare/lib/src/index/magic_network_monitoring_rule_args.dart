// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_magic_network_monitoring_rule_magic_network_monitoring_rule_args_doc}
/// The set of arguments for MagicNetworkMonitoringRule.
/// {@endtemplate}
/// {@macro pulumi_index_magic_network_monitoring_rule_magic_network_monitoring_rule_args_doc}
class const MagicNetworkMonitoringRuleArgs({
  required final pulumi.Input<String> accountId,

  /// Toggle on if you would like Cloudflare to automatically advertise the IP Prefixes within the rule via Magic Transit when the rule is triggered. Only available for users of Magic Transit.
  required final pulumi.Input<bool> automaticAdvertisement,

  /// The number of bits per second for the rule. When this value is exceeded for the set duration, an alert notification is sent. Minimum of 1 and no maximum.
  final pulumi.Input<double?>? bandwidthThreshold,

  /// The amount of time that the rule threshold must be exceeded to send an alert notification. The final value must be equivalent to one of the following 8 values ["1m","5m","10m","15m","20m","30m","45m","60m"].
  /// Available values: "1m", "5m", "10m", "15m", "20m", "30m", "45m", "60m".
  final pulumi.Input<String?>? duration,

  /// The name of the rule. Must be unique. Supports characters A-Z, a-z, 0-9, underscore (_), dash (-), period (.), and tilde (~). You can’t have a space in the rule name. Max 256 characters.
  required final pulumi.Input<String> name,

  /// The number of packets per second for the rule. When this value is exceeded for the set duration, an alert notification is sent. Minimum of 1 and no maximum.
  final pulumi.Input<double?>? packetThreshold,

  /// Prefix match type to be applied for a prefix auto advertisement when using an advancedDdos rule.
  /// Available values: "exact", "subnet", "supernet".
  final pulumi.Input<String?>? prefixMatch,
  required final pulumi.Input<List<String>> prefixes,

  /// MNM rule type.
  /// Available values: "threshold", "zscore", "advancedDdos".
  required final pulumi.Input<String> type,

  /// Level of sensitivity set for zscore rules.
  /// Available values: "low", "medium", "high".
  final pulumi.Input<String?>? zscoreSensitivity,

  /// Target of the zscore rule analysis.
  /// Available values: "bits", "packets".
  final pulumi.Input<String?>? zscoreTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'automaticAdvertisement': automaticAdvertisement,
      'bandwidthThreshold': ?bandwidthThreshold,
      'duration': ?duration,
      'name': name,
      'packetThreshold': ?packetThreshold,
      'prefixMatch': ?prefixMatch,
      'prefixes': prefixes,
      'type': type,
      'zscoreSensitivity': ?zscoreSensitivity,
      'zscoreTarget': ?zscoreTarget,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      automaticAdvertisement: pulumi.decodeInput(
        map['automaticAdvertisement'],
        pulumi.decodeBool,
      ),
      bandwidthThreshold: pulumi.decodeOptionalInput(
        map['bandwidthThreshold'],
        pulumi.decodeNumber,
      ),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      packetThreshold: pulumi.decodeOptionalInput(
        map['packetThreshold'],
        pulumi.decodeNumber,
      ),
      prefixMatch: pulumi.decodeOptionalInput(
        map['prefixMatch'],
        pulumi.decodeString,
      ),
      prefixes: pulumi.decodeInput(
        map['prefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      zscoreSensitivity: pulumi.decodeOptionalInput(
        map['zscoreSensitivity'],
        pulumi.decodeString,
      ),
      zscoreTarget: pulumi.decodeOptionalInput(
        map['zscoreTarget'],
        pulumi.decodeString,
      ),
    );
  }
}
