// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_device_default_profile_local_domain_fallback_domain.dart';

/// Input properties used for looking up and filtering ZeroTrustDeviceDefaultProfileLocalDomainFallback resources.
class const ZeroTrustDeviceDefaultProfileLocalDomainFallbackState({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<
    List<ZeroTrustDeviceDefaultProfileLocalDomainFallbackDomain>?
  >?
  domains,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'domains':
          ?pulumi.Input.mapOptionalInputValue<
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
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      domains: pulumi.decodeOptionalInput(
        map['domains'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDeviceDefaultProfileLocalDomainFallbackDomain.fromMap,
        ),
      ),
    );
  }
}
