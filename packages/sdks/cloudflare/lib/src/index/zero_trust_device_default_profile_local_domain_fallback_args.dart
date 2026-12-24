// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_device_default_profile_local_domain_fallback_domain.dart';

/// {@template pulumi_index_zero_trust_device_default_profile_local_domain_fallback_zero_trust_device_default_profile_local_domain_fallback_args_doc}
/// The set of arguments for ZeroTrustDeviceDefaultProfileLocalDomainFallback.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_device_default_profile_local_domain_fallback_zero_trust_device_default_profile_local_domain_fallback_args_doc}
class const ZeroTrustDeviceDefaultProfileLocalDomainFallbackArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<
    List<ZeroTrustDeviceDefaultProfileLocalDomainFallbackDomain>
  >
  domains,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'domains':
          pulumi.Input.mapInputValue<
            List<ZeroTrustDeviceDefaultProfileLocalDomainFallbackDomain>,
            List<Map<String, dynamic>>
          >(
            domains,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDeviceDefaultProfileLocalDomainFallbackDomain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      domains: pulumi.decodeInput(
        map['domains'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDeviceDefaultProfileLocalDomainFallbackDomain.fromMap,
        ),
      ),
    );
  }
}
