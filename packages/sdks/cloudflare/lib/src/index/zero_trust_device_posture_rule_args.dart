// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_device_posture_rule_input.dart';
import 'zero_trust_device_posture_rule_match.dart';

/// {@template pulumi_index_zero_trust_device_posture_rule_zero_trust_device_posture_rule_args_doc}
/// The set of arguments for ZeroTrustDevicePostureRule.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_device_posture_rule_zero_trust_device_posture_rule_args_doc}
class const ZeroTrustDevicePostureRuleArgs({
  required final pulumi.Input<String> accountId,

  /// The description of the device posture rule.
  final pulumi.Input<String?>? description,

  /// Sets the expiration time for a posture check result. If empty, the result remains valid until it is overwritten by new data from the WARP client.
  final pulumi.Input<String?>? expiration,

  /// The value to be checked against.
  final pulumi.Input<ZeroTrustDevicePostureRuleInput?>? input,

  /// The conditions that the client must match to run the rule.
  final pulumi.Input<List<ZeroTrustDevicePostureRuleMatch>?>? matches,

  /// The name of the device posture rule.
  final pulumi.Input<String?>? name,

  /// Polling frequency for the WARP client posture check. Default: `5m` (poll every five minutes). Minimum: `1m`.
  final pulumi.Input<String?>? schedule,

  /// The type of device posture rule.
  /// Available values: "file", "application", "tanium", "gateway", "warp", "disk*encryption", "serial*number", "sentinelone", "carbonblack", "firewall", "os*version", "domain*joined", "client*certificate", "client*certificate*v2", "antivirus", "unique*client*id", "kolide", "tanium*s2s", "crowdstrike*s2s", "intune", "workspace*one", "sentinelone*s2s", "custom*s2s".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'description': ?description,
      'expiration': ?expiration,
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDevicePostureRuleInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'matches':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDevicePostureRuleMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDevicePostureRuleMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'schedule': ?schedule,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expiration: pulumi.decodeOptionalInput(
        map['expiration'],
        pulumi.decodeString,
      ),
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        ZeroTrustDevicePostureRuleInput.fromMap,
      ),
      matches: pulumi.decodeOptionalInput(
        map['matches'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDevicePostureRuleMatch.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
