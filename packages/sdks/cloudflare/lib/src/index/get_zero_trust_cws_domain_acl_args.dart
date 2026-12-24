// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_domain_acl_filter.dart';

/// {@template pulumi_index_get_zero_trust_cws_domain_acl_get_zero_trust_cws_domain_acl_args_doc}
/// Arguments for getZeroTrustCwsDomainAcl.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_cws_domain_acl_get_zero_trust_cws_domain_acl_args_doc}
class const GetZeroTrustCwsDomainAclArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,

  /// ID of the domain ACL to retrieve
  final pulumi.Input<String?>? domainAclId,
  final pulumi.Input<GetZeroTrustCwsDomainAclFilter?>? filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'domainAclId': ?domainAclId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustCwsDomainAclFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      domainAclId: pulumi.decodeOptionalInput(
        map['domainAclId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustCwsDomainAclFilter.fromMap,
      ),
    );
  }
}
