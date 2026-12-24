// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_cws_domain_acl_entry.dart';

/// {@template pulumi_index_zero_trust_cws_domain_acl_zero_trust_cws_domain_acl_args_doc}
/// The set of arguments for ZeroTrustCwsDomainAcl.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_cws_domain_acl_zero_trust_cws_domain_acl_args_doc}
class const ZeroTrustCwsDomainAclArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,

  /// Default action when no entry matches
  /// Available values: "ALLOW", "BLOCK".
  required final pulumi.Input<String> defaultAction,

  /// Domain entries for this ACL. Each domain must appear at most once.
  required final pulumi.Input<List<ZeroTrustCwsDomainAclEntry>> entries,

  /// Name of the domain ACL
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'defaultAction': defaultAction,
      'entries':
          pulumi.Input.mapInputValue<
            List<ZeroTrustCwsDomainAclEntry>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustCwsDomainAclEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      defaultAction: pulumi.decodeInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      entries: pulumi.decodeInput(
        map['entries'],
        (value) =>
            pulumi.decodeObjectList(value, ZeroTrustCwsDomainAclEntry.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
