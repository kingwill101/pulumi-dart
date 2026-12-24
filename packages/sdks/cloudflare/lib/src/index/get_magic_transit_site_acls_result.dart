// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_site_acls_result_lan1.dart';
import 'get_magic_transit_site_acls_result_lan2.dart';

class const GetMagicTransitSiteAclsResult({
  /// Description for the ACL.
  required final pulumi.Input<String> description,

  /// The desired forwarding action for this ACL policy. If set to "false", the policy will forward traffic to Cloudflare. If set to "true", the policy will forward traffic locally on the Magic Connector. If not included in request, will default to false.
  required final pulumi.Input<bool> forwardLocally,

  /// Identifier
  required final pulumi.Input<String> id,
  required final pulumi.Input<GetMagicTransitSiteAclsResultLan1> lan1,
  required final pulumi.Input<GetMagicTransitSiteAclsResultLan2> lan2,

  /// The name of the ACL.
  required final pulumi.Input<String> name,
  required final pulumi.Input<List<String>> protocols,

  /// The desired traffic direction for this ACL policy. If set to "false", the policy will allow bidirectional traffic. If set to "true", the policy will only allow traffic in one direction. If not included in request, will default to false.
  required final pulumi.Input<bool> unidirectional,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'forwardLocally': forwardLocally,
      'id': id,
      'lan1':
          pulumi.Input.mapInputValue<
            GetMagicTransitSiteAclsResultLan1,
            Map<String, dynamic>
          >(lan1, (value) => value.toMap()),
      'lan2':
          pulumi.Input.mapInputValue<
            GetMagicTransitSiteAclsResultLan2,
            Map<String, dynamic>
          >(lan2, (value) => value.toMap()),
      'name': name,
      'protocols': protocols,
      'unidirectional': unidirectional,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      forwardLocally: pulumi.decodeInput(
        map['forwardLocally'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lan1: pulumi.decodeObjectInput(
        map['lan1'],
        GetMagicTransitSiteAclsResultLan1.fromMap,
      ),
      lan2: pulumi.decodeObjectInput(
        map['lan2'],
        GetMagicTransitSiteAclsResultLan2.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protocols: pulumi.decodeInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      unidirectional: pulumi.decodeInput(
        map['unidirectional'],
        pulumi.decodeBool,
      ),
    );
  }
}
