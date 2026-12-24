// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_address_range.dart';
import 'open_authentication_access_policies.dart';

/// The access control configuration policy.
class const FlowAccessControlConfigurationPolicy({
  /// The allowed caller IP address ranges.
  final pulumi.Input<List<IpAddressRange>?>? allowedCallerIpAddresses,

  /// The authentication policies for workflow.
  final pulumi.Input<OpenAuthenticationAccessPolicies?>?
  openAuthenticationPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedCallerIpAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpAddressRange>,
            List<Map<String, dynamic>>
          >(
            allowedCallerIpAddresses,
            (value) =>
                pulumi.Input.encodeList<IpAddressRange, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'openAuthenticationPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            OpenAuthenticationAccessPolicies,
            Map<String, dynamic>
          >(openAuthenticationPolicies, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedCallerIpAddresses: pulumi.decodeOptionalInput(
        map['allowedCallerIpAddresses'],
        (value) => pulumi.decodeObjectList(value, IpAddressRange.fromMap),
      ),
      openAuthenticationPolicies: pulumi.decodeOptionalObjectInput(
        map['openAuthenticationPolicies'],
        OpenAuthenticationAccessPolicies.fromMap,
      ),
    );
  }
}
