// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_device_custom_profile_local_domain_fallback_domain.dart';

/// {@template pulumi_index_zero_trust_device_custom_profile_local_domain_fallback_zero_trust_device_custom_profile_local_domain_fallback_args_doc}
/// The set of arguments for ZeroTrustDeviceCustomProfileLocalDomainFallback.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_device_custom_profile_local_domain_fallback_zero_trust_device_custom_profile_local_domain_fallback_args_doc}
class const ZeroTrustDeviceCustomProfileLocalDomainFallbackArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<
    List<ZeroTrustDeviceCustomProfileLocalDomainFallbackDomain>
  >
  domains,
  required final pulumi.Input<String> policyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'domains':
          pulumi.Input.mapInputValue<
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
      'policyId': policyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      domains: pulumi.decodeInput(
        map['domains'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDeviceCustomProfileLocalDomainFallbackDomain.fromMap,
        ),
      ),
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
    );
  }
}
