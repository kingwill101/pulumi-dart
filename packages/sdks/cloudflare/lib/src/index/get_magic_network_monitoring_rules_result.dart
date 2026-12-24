// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMagicNetworkMonitoringRulesResult({
  /// Toggle on if you would like Cloudflare to automatically advertise the IP Prefixes within the rule via Magic Transit when the rule is triggered. Only available for users of Magic Transit.
  required final pulumi.Input<bool> automaticAdvertisement,

  /// The number of bits per second for the rule. When this value is exceeded for the set duration, an alert notification is sent. Minimum of 1 and no maximum.
  required final pulumi.Input<double> bandwidthThreshold,

  /// The amount of time that the rule threshold must be exceeded to send an alert notification. The final value must be equivalent to one of the following 8 values ["1m","5m","10m","15m","20m","30m","45m","60m"].
  /// Available values: "1m", "5m", "10m", "15m", "20m", "30m", "45m", "60m".
  required final pulumi.Input<String> duration,

  /// The id of the rule. Must be unique.
  required final pulumi.Input<String> id,

  /// The name of the rule. Must be unique. Supports characters A-Z, a-z, 0-9, underscore (_), dash (-), period (.), and tilde (~). You can’t have a space in the rule name. Max 256 characters.
  required final pulumi.Input<String> name,

  /// The number of packets per second for the rule. When this value is exceeded for the set duration, an alert notification is sent. Minimum of 1 and no maximum.
  required final pulumi.Input<double> packetThreshold,

  /// Prefix match type to be applied for a prefix auto advertisement when using an advancedDdos rule.
  /// Available values: "exact", "subnet", "supernet".
  required final pulumi.Input<String> prefixMatch,
  required final pulumi.Input<List<String>> prefixes,

  /// MNM rule type.
  /// Available values: "threshold", "zscore", "advancedDdos".
  required final pulumi.Input<String> type,

  /// Level of sensitivity set for zscore rules.
  /// Available values: "low", "medium", "high".
  required final pulumi.Input<String> zscoreSensitivity,

  /// Target of the zscore rule analysis.
  /// Available values: "bits", "packets".
  required final pulumi.Input<String> zscoreTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticAdvertisement': automaticAdvertisement,
      'bandwidthThreshold': bandwidthThreshold,
      'duration': duration,
      'id': id,
      'name': name,
      'packetThreshold': packetThreshold,
      'prefixMatch': prefixMatch,
      'prefixes': prefixes,
      'type': type,
      'zscoreSensitivity': zscoreSensitivity,
      'zscoreTarget': zscoreTarget,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticAdvertisement: pulumi.decodeInput(
        map['automaticAdvertisement'],
        pulumi.decodeBool,
      ),
      bandwidthThreshold: pulumi.decodeInput(
        map['bandwidthThreshold'],
        pulumi.decodeNumber,
      ),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      packetThreshold: pulumi.decodeInput(
        map['packetThreshold'],
        pulumi.decodeNumber,
      ),
      prefixMatch: pulumi.decodeInput(map['prefixMatch'], pulumi.decodeString),
      prefixes: pulumi.decodeInput(
        map['prefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      zscoreSensitivity: pulumi.decodeInput(
        map['zscoreSensitivity'],
        pulumi.decodeString,
      ),
      zscoreTarget: pulumi.decodeInput(
        map['zscoreTarget'],
        pulumi.decodeString,
      ),
    );
  }
}
