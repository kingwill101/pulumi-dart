// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'magic_transit_site_acl_lan1.dart';
import 'magic_transit_site_acl_lan2.dart';

/// {@template pulumi_index_magic_transit_site_acl_magic_transit_site_acl_args_doc}
/// The set of arguments for MagicTransitSiteAcl.
/// {@endtemplate}
/// {@macro pulumi_index_magic_transit_site_acl_magic_transit_site_acl_args_doc}
class const MagicTransitSiteAclArgs({
  /// Identifier
  required final pulumi.Input<String> accountId,

  /// Description for the ACL.
  final pulumi.Input<String?>? description,

  /// The desired forwarding action for this ACL policy. If set to "false", the policy will forward traffic to Cloudflare. If set to "true", the policy will forward traffic locally on the Magic Connector. If not included in request, will default to false.
  final pulumi.Input<bool?>? forwardLocally,
  required final pulumi.Input<MagicTransitSiteAclLan1> lan1,
  required final pulumi.Input<MagicTransitSiteAclLan2> lan2,

  /// The name of the ACL.
  required final pulumi.Input<String> name,
  final pulumi.Input<List<String>?>? protocols,

  /// Identifier
  required final pulumi.Input<String> siteId,

  /// The desired traffic direction for this ACL policy. If set to "false", the policy will allow bidirectional traffic. If set to "true", the policy will only allow traffic in one direction. If not included in request, will default to false.
  final pulumi.Input<bool?>? unidirectional,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'description': ?description,
      'forwardLocally': ?forwardLocally,
      'lan1':
          pulumi.Input.mapInputValue<
            MagicTransitSiteAclLan1,
            Map<String, dynamic>
          >(lan1, (value) => value.toMap()),
      'lan2':
          pulumi.Input.mapInputValue<
            MagicTransitSiteAclLan2,
            Map<String, dynamic>
          >(lan2, (value) => value.toMap()),
      'name': name,
      'protocols': ?protocols,
      'siteId': siteId,
      'unidirectional': ?unidirectional,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      forwardLocally: pulumi.decodeOptionalInput(
        map['forwardLocally'],
        pulumi.decodeBool,
      ),
      lan1: pulumi.decodeObjectInput(
        map['lan1'],
        MagicTransitSiteAclLan1.fromMap,
      ),
      lan2: pulumi.decodeObjectInput(
        map['lan2'],
        MagicTransitSiteAclLan2.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
      unidirectional: pulumi.decodeOptionalInput(
        map['unidirectional'],
        pulumi.decodeBool,
      ),
    );
  }
}
