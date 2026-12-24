// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_intrusion_detection_bypass_traffic_specifications.dart';
import 'firewall_policy_intrusion_detection_signature_specification.dart';

/// The operation for configuring intrusion detection.
class const FirewallPolicyIntrusionDetectionConfiguration({
  /// List of rules for traffic to bypass.
  final pulumi.Input<
    List<FirewallPolicyIntrusionDetectionBypassTrafficSpecifications>?
  >?
  bypassTrafficSettings,

  /// IDPS Private IP address ranges are used to identify traffic direction (i.e. inbound, outbound, etc.). By default, only ranges defined by IANA RFC 1918 are considered private IP addresses. To modify default ranges, specify your Private IP address ranges with this property
  final pulumi.Input<List<String>?>? privateRanges,

  /// List of specific signatures states.
  final pulumi.Input<
    List<FirewallPolicyIntrusionDetectionSignatureSpecification>?
  >?
  signatureOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypassTrafficSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyIntrusionDetectionBypassTrafficSpecifications>,
            List<Map<String, dynamic>>
          >(
            bypassTrafficSettings,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyIntrusionDetectionBypassTrafficSpecifications,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateRanges': ?privateRanges,
      'signatureOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyIntrusionDetectionSignatureSpecification>,
            List<Map<String, dynamic>>
          >(
            signatureOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyIntrusionDetectionSignatureSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypassTrafficSettings: pulumi.decodeOptionalInput(
        map['bypassTrafficSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyIntrusionDetectionBypassTrafficSpecifications.fromMap,
        ),
      ),
      privateRanges: pulumi.decodeOptionalInput(
        map['privateRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      signatureOverrides: pulumi.decodeOptionalInput(
        map['signatureOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyIntrusionDetectionSignatureSpecification.fromMap,
        ),
      ),
    );
  }
}
