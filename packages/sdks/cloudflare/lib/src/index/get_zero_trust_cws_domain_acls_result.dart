// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_domain_acls_result_entry.dart';

class const GetZeroTrustCwsDomainAclsResult({
  required final pulumi.Input<String> createdAt,

  /// Action applied when no entry matches the request domain
  /// Available values: "ALLOW", "BLOCK".
  required final pulumi.Input<String> defaultAction,

  /// Per-domain action overrides. Each domain appears at most once.
  required final pulumi.Input<List<GetZeroTrustCwsDomainAclsResultEntry>>
  entries,

  /// Server-assigned UUID
  required final pulumi.Input<String> id,

  /// Human-readable name; unique per account
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'defaultAction': defaultAction,
      'entries':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustCwsDomainAclsResultEntry>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustCwsDomainAclsResultEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'name': name,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      defaultAction: pulumi.decodeInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      entries: pulumi.decodeInput(
        map['entries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustCwsDomainAclsResultEntry.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
