// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_device_posture_rule_input.dart';
import 'get_zero_trust_device_posture_rule_match.dart';

/// Result data returned by getZeroTrustDevicePostureRule.
class const GetZeroTrustDevicePostureRuleResult({
  final String? accountId,

  /// The description of the device posture rule.
  final String? description,

  /// Whether the rule is enabled. This is a computed, read-only value. It is false for deprecated Kolide posture rules that still use the issueCount input, and true otherwise.
  final bool? enabled,

  /// Sets the expiration time for a posture check result. If empty, the result remains valid until it is overwritten by new data from the WARP client.
  final String? expiration,

  /// API UUID.
  final String? id,

  /// The value to be checked against.
  final GetZeroTrustDevicePostureRuleInput? input,

  /// The conditions that the client must match to run the rule.
  final List<GetZeroTrustDevicePostureRuleMatch>? matches,

  /// The name of the device posture rule.
  final String? name,

  /// API UUID.
  final String? ruleId,

  /// Polling frequency for the WARP client posture check. Default: `5m` (poll every five minutes). Minimum: `1m`.
  final String? schedule,

  /// The type of device posture rule.
  /// Available values: "file", "application", "tanium", "gateway", "warp", "disk*encryption", "serial*number", "sentinelone", "carbonblack", "firewall", "os*version", "domain*joined", "client*certificate", "client*certificate*v2", "antivirus", "unique*client*id", "kolide", "tanium*s2s", "crowdstrike*s2s", "intune", "workspace*one", "sentinelone*s2s", "custom*s2s".
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'description': ?description,
      'enabled': ?enabled,
      'expiration': ?expiration,
      'id': ?id,
      'input': ?input?.toMap(),
      'matches': ?switch (matches) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDevicePostureRuleMatch,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'ruleId': ?ruleId,
      'schedule': ?schedule,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      expiration: pulumi.decodeOptional(map['expiration'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      input: pulumi.decodeNullableObject(
        map['input'],
        GetZeroTrustDevicePostureRuleInput.fromMap,
      ),
      matches: pulumi.decodeOptional(
        map['matches'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDevicePostureRuleMatch.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ruleId: pulumi.decodeOptional(map['ruleId'], pulumi.decodeString),
      schedule: pulumi.decodeOptional(map['schedule'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
