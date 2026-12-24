// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_device_posture_rules_result_input.dart';
import 'get_zero_trust_device_posture_rules_result_match.dart';

class const GetZeroTrustDevicePostureRulesResult({
  /// The description of the device posture rule.
  required final pulumi.Input<String> description,

  /// Whether the rule is enabled. This is a computed, read-only value. It is false for deprecated Kolide posture rules that still use the issueCount input, and true otherwise.
  required final pulumi.Input<bool> enabled,

  /// Sets the expiration time for a posture check result. If empty, the result remains valid until it is overwritten by new data from the WARP client.
  required final pulumi.Input<String> expiration,

  /// API UUID.
  required final pulumi.Input<String> id,

  /// The value to be checked against.
  required final pulumi.Input<GetZeroTrustDevicePostureRulesResultInput> input,

  /// The conditions that the client must match to run the rule.
  required final pulumi.Input<List<GetZeroTrustDevicePostureRulesResultMatch>>
  matches,

  /// The name of the device posture rule.
  required final pulumi.Input<String> name,

  /// Polling frequency for the WARP client posture check. Default: `5m` (poll every five minutes). Minimum: `1m`.
  required final pulumi.Input<String> schedule,

  /// The type of device posture rule.
  /// Available values: "file", "application", "tanium", "gateway", "warp", "disk*encryption", "serial*number", "sentinelone", "carbonblack", "firewall", "os*version", "domain*joined", "client*certificate", "client*certificate*v2", "antivirus", "unique*client*id", "kolide", "tanium*s2s", "crowdstrike*s2s", "intune", "workspace*one", "sentinelone*s2s", "custom*s2s".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'enabled': enabled,
      'expiration': expiration,
      'id': id,
      'input':
          pulumi.Input.mapInputValue<
            GetZeroTrustDevicePostureRulesResultInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'matches':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustDevicePostureRulesResultMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDevicePostureRulesResultMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'schedule': schedule,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      expiration: pulumi.decodeInput(map['expiration'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      input: pulumi.decodeObjectInput(
        map['input'],
        GetZeroTrustDevicePostureRulesResultInput.fromMap,
      ),
      matches: pulumi.decodeInput(
        map['matches'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDevicePostureRulesResultMatch.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schedule: pulumi.decodeInput(map['schedule'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
