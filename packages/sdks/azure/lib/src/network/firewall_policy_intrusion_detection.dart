// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_intrusion_detection_signature_override.dart';
import 'firewall_policy_intrusion_detection_traffic_bypass.dart';

class const FirewallPolicyIntrusionDetection({
  /// In which mode you want to run intrusion detection: `Off`, `Alert` or `Deny`.
  final pulumi.Input<String?>? mode,

  /// A list of Private IP address ranges to identify traffic direction. By default, only ranges defined by IANA RFC 1918 are considered private IP addresses.
  final pulumi.Input<List<String>?>? privateRanges,

  /// One or more `signatureOverrides` blocks as defined below.
  final pulumi.Input<List<FirewallPolicyIntrusionDetectionSignatureOverride>?>?
  signatureOverrides,

  /// One or more `trafficBypass` blocks as defined below.
  final pulumi.Input<List<FirewallPolicyIntrusionDetectionTrafficBypass>?>?
  trafficBypasses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'privateRanges': ?privateRanges,
      'signatureOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyIntrusionDetectionSignatureOverride>,
            List<Map<String, dynamic>>
          >(
            signatureOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyIntrusionDetectionSignatureOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trafficBypasses':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyIntrusionDetectionTrafficBypass>,
            List<Map<String, dynamic>>
          >(
            trafficBypasses,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyIntrusionDetectionTrafficBypass,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      privateRanges: pulumi.decodeOptionalInput(
        map['privateRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      signatureOverrides: pulumi.decodeOptionalInput(
        map['signatureOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyIntrusionDetectionSignatureOverride.fromMap,
        ),
      ),
      trafficBypasses: pulumi.decodeOptionalInput(
        map['trafficBypasses'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyIntrusionDetectionTrafficBypass.fromMap,
        ),
      ),
    );
  }
}
