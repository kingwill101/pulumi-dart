// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_local_fallback_domain_domain.dart';

/// {@template pulumi_index_zero_trust_local_fallback_domain_zero_trust_local_fallback_domain_args_doc}
/// The set of arguments for ZeroTrustLocalFallbackDomain.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_local_fallback_domain_zero_trust_local_fallback_domain_args_doc}
class const ZeroTrustLocalFallbackDomainArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<List<ZeroTrustLocalFallbackDomainDomain>> domains,
  required final pulumi.Input<String> policyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'domains':
          pulumi.Input.mapInputValue<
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
          ZeroTrustLocalFallbackDomainDomain.fromMap,
        ),
      ),
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
    );
  }
}
