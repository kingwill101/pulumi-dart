// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_cws_domain_acl_entry.dart';

/// Input properties used for looking up and filtering ZeroTrustCwsDomainAcl resources.
class const ZeroTrustCwsDomainAclState({
  /// Cloudflare account ID (32-character hexadecimal string)
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,

  /// Default action when no entry matches
  /// Available values: "ALLOW", "BLOCK".
  final pulumi.Input<String?>? defaultAction,

  /// Domain entries for this ACL. Each domain must appear at most once.
  final pulumi.Input<List<ZeroTrustCwsDomainAclEntry>?>? entries,

  /// Name of the domain ACL
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'defaultAction': ?defaultAction,
      'entries':
          ?pulumi.Input.mapOptionalInputValue<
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
      'name': ?name,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      defaultAction: pulumi.decodeOptionalInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      entries: pulumi.decodeOptionalInput(
        map['entries'],
        (value) =>
            pulumi.decodeObjectList(value, ZeroTrustCwsDomainAclEntry.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
