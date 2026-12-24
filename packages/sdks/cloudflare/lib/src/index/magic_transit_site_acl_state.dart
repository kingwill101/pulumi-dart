// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'magic_transit_site_acl_lan1.dart';
import 'magic_transit_site_acl_lan2.dart';

/// Input properties used for looking up and filtering MagicTransitSiteAcl resources.
class const MagicTransitSiteAclState({
  /// Identifier
  final pulumi.Input<String?>? accountId,

  /// Description for the ACL.
  final pulumi.Input<String?>? description,

  /// The desired forwarding action for this ACL policy. If set to "false", the policy will forward traffic to Cloudflare. If set to "true", the policy will forward traffic locally on the Magic Connector. If not included in request, will default to false.
  final pulumi.Input<bool?>? forwardLocally,
  final pulumi.Input<MagicTransitSiteAclLan1?>? lan1,
  final pulumi.Input<MagicTransitSiteAclLan2?>? lan2,

  /// The name of the ACL.
  final pulumi.Input<String?>? name,
  final pulumi.Input<List<String>?>? protocols,

  /// Identifier
  final pulumi.Input<String?>? siteId,

  /// The desired traffic direction for this ACL policy. If set to "false", the policy will allow bidirectional traffic. If set to "true", the policy will only allow traffic in one direction. If not included in request, will default to false.
  final pulumi.Input<bool?>? unidirectional,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'description': ?description,
      'forwardLocally': ?forwardLocally,
      'lan1':
          ?pulumi.Input.mapOptionalInputValue<
            MagicTransitSiteAclLan1,
            Map<String, dynamic>
          >(lan1, (value) => value.toMap()),
      'lan2':
          ?pulumi.Input.mapOptionalInputValue<
            MagicTransitSiteAclLan2,
            Map<String, dynamic>
          >(lan2, (value) => value.toMap()),
      'name': ?name,
      'protocols': ?protocols,
      'siteId': ?siteId,
      'unidirectional': ?unidirectional,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      forwardLocally: pulumi.decodeOptionalInput(
        map['forwardLocally'],
        pulumi.decodeBool,
      ),
      lan1: pulumi.decodeOptionalObjectInput(
        map['lan1'],
        MagicTransitSiteAclLan1.fromMap,
      ),
      lan2: pulumi.decodeOptionalObjectInput(
        map['lan2'],
        MagicTransitSiteAclLan2.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      siteId: pulumi.decodeOptionalInput(map['siteId'], pulumi.decodeString),
      unidirectional: pulumi.decodeOptionalInput(
        map['unidirectional'],
        pulumi.decodeBool,
      ),
    );
  }
}
