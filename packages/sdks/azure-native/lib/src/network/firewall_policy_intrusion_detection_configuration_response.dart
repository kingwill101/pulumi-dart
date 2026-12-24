// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_intrusion_detection_bypass_traffic_specifications_response.dart';
import 'firewall_policy_intrusion_detection_signature_specification_response.dart';

/// The operation for configuring intrusion detection.
class const FirewallPolicyIntrusionDetectionConfigurationResponse({
  /// List of rules for traffic to bypass.
  final pulumi.Input<
    List<FirewallPolicyIntrusionDetectionBypassTrafficSpecificationsResponse>?
  >?
  bypassTrafficSettings,

  /// IDPS Private IP address ranges are used to identify traffic direction (i.e. inbound, outbound, etc.). By default, only ranges defined by IANA RFC 1918 are considered private IP addresses. To modify default ranges, specify your Private IP address ranges with this property
  final pulumi.Input<List<String>?>? privateRanges,

  /// List of specific signatures states.
  final pulumi.Input<
    List<FirewallPolicyIntrusionDetectionSignatureSpecificationResponse>?
  >?
  signatureOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypassTrafficSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FirewallPolicyIntrusionDetectionBypassTrafficSpecificationsResponse
            >,
            List<Map<String, dynamic>>
          >(
            bypassTrafficSettings,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyIntrusionDetectionBypassTrafficSpecificationsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateRanges': ?privateRanges,
      'signatureOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FirewallPolicyIntrusionDetectionSignatureSpecificationResponse
            >,
            List<Map<String, dynamic>>
          >(
            signatureOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyIntrusionDetectionSignatureSpecificationResponse,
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
          FirewallPolicyIntrusionDetectionBypassTrafficSpecificationsResponse
              .fromMap,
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
          FirewallPolicyIntrusionDetectionSignatureSpecificationResponse
              .fromMap,
        ),
      ),
    );
  }
}
