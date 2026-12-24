// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_posture_rule_input.dart';
import 'device_posture_rule_match.dart';

/// Input properties used for looking up and filtering DevicePostureRule resources.
class const DevicePostureRuleState({
  final pulumi.Input<String?>? accountId,

  /// The description of the device posture rule.
  final pulumi.Input<String?>? description,

  /// Whether the rule is enabled. This is a computed, read-only value. It is false for deprecated Kolide posture rules that still use the issueCount input, and true otherwise.
  final pulumi.Input<bool?>? enabled,

  /// Sets the expiration time for a posture check result. If empty, the result remains valid until it is overwritten by new data from the WARP client.
  final pulumi.Input<String?>? expiration,

  /// The value to be checked against.
  final pulumi.Input<DevicePostureRuleInput?>? input,

  /// The conditions that the client must match to run the rule.
  final pulumi.Input<List<DevicePostureRuleMatch>?>? matches,

  /// The name of the device posture rule.
  final pulumi.Input<String?>? name,

  /// Polling frequency for the WARP client posture check. Default: `5m` (poll every five minutes). Minimum: `1m`.
  final pulumi.Input<String?>? schedule,

  /// The type of device posture rule.
  /// Available values: "file", "application", "tanium", "gateway", "warp", "disk*encryption", "serial*number", "sentinelone", "carbonblack", "firewall", "os*version", "domain*joined", "client*certificate", "client*certificate*v2", "antivirus", "unique*client*id", "kolide", "tanium*s2s", "crowdstrike*s2s", "intune", "workspace*one", "sentinelone*s2s", "custom*s2s".
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'description': ?description,
      'enabled': ?enabled,
      'expiration': ?expiration,
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            DevicePostureRuleInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'matches':
          ?pulumi.Input.mapOptionalInputValue<
            List<DevicePostureRuleMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  DevicePostureRuleMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'schedule': ?schedule,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expiration: pulumi.decodeOptionalInput(
        map['expiration'],
        pulumi.decodeString,
      ),
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        DevicePostureRuleInput.fromMap,
      ),
      matches: pulumi.decodeOptionalInput(
        map['matches'],
        (value) =>
            pulumi.decodeObjectList(value, DevicePostureRuleMatch.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
