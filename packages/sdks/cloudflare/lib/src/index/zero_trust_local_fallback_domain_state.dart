// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_local_fallback_domain_domain.dart';

/// Input properties used for looking up and filtering ZeroTrustLocalFallbackDomain resources.
class const ZeroTrustLocalFallbackDomainState({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<List<ZeroTrustLocalFallbackDomainDomain>?>? domains,
  final pulumi.Input<String?>? policyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'domains':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustLocalFallbackDomainDomain>,
            List<Map<String, dynamic>>
          >(
            domains,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustLocalFallbackDomainDomain,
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
          ZeroTrustLocalFallbackDomainDomain.fromMap,
        ),
      ),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
    );
  }
}
