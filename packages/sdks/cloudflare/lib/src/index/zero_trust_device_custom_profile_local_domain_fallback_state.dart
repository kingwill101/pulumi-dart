// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_device_custom_profile_local_domain_fallback_domain.dart';

/// Input properties used for looking up and filtering ZeroTrustDeviceCustomProfileLocalDomainFallback resources.
class const ZeroTrustDeviceCustomProfileLocalDomainFallbackState({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<
    List<ZeroTrustDeviceCustomProfileLocalDomainFallbackDomain>?
  >?
  domains,
  final pulumi.Input<String?>? policyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'domains':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDeviceCustomProfileLocalDomainFallbackDomain>,
            List<Map<String, dynamic>>
          >(
            domains,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDeviceCustomProfileLocalDomainFallbackDomain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policyId': ?policyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      domains: pulumi.decodeOptionalInput(
        map['domains'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDeviceCustomProfileLocalDomainFallbackDomain.fromMap,
        ),
      ),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
    );
  }
}
