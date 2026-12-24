// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_site_acl_lan1.dart';
import 'get_magic_transit_site_acl_lan2.dart';

/// Result data returned by getMagicTransitSiteAcl.
class const GetMagicTransitSiteAclResult({
  /// Identifier
  final String? accountId,

  /// Identifier
  final String? aclId,

  /// Description for the ACL.
  final String? description,

  /// The desired forwarding action for this ACL policy. If set to "false", the policy will forward traffic to Cloudflare. If set to "true", the policy will forward traffic locally on the Magic Connector. If not included in request, will default to false.
  final bool? forwardLocally,

  /// Identifier
  final String? id,
  final GetMagicTransitSiteAclLan1? lan1,
  final GetMagicTransitSiteAclLan2? lan2,

  /// The name of the ACL.
  final String? name,
  final List<String>? protocols,

  /// Identifier
  final String? siteId,

  /// The desired traffic direction for this ACL policy. If set to "false", the policy will allow bidirectional traffic. If set to "true", the policy will only allow traffic in one direction. If not included in request, will default to false.
  final bool? unidirectional,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'aclId': ?aclId,
      'description': ?description,
      'forwardLocally': ?forwardLocally,
      'id': ?id,
      'lan1': ?lan1?.toMap(),
      'lan2': ?lan2?.toMap(),
      'name': ?name,
      'protocols': ?protocols,
      'siteId': ?siteId,
      'unidirectional': ?unidirectional,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      aclId: pulumi.decodeOptional(map['aclId'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      forwardLocally: pulumi.decodeOptional(
        map['forwardLocally'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lan1: pulumi.decodeNullableObject(
        map['lan1'],
        GetMagicTransitSiteAclLan1.fromMap,
      ),
      lan2: pulumi.decodeNullableObject(
        map['lan2'],
        GetMagicTransitSiteAclLan2.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      protocols: pulumi.decodeOptional(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      siteId: pulumi.decodeOptional(map['siteId'], pulumi.decodeString),
      unidirectional: pulumi.decodeOptional(
        map['unidirectional'],
        pulumi.decodeBool,
      ),
    );
  }
}
