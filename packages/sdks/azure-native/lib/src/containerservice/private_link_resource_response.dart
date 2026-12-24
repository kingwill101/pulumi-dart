// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A private link resource
class const PrivateLinkResourceResponse({
  /// The group ID of the resource.
  final pulumi.Input<String?>? groupId,

  /// The ID of the private link resource.
  final pulumi.Input<String?>? id,

  /// The name of the private link resource.
  final pulumi.Input<String?>? name,

  /// The private link service ID of the resource, this field is exposed only to NRP internally.
  required final pulumi.Input<String> privateLinkServiceID,

  /// The RequiredMembers of the resource
  final pulumi.Input<List<String>?>? requiredMembers,

  /// The resource type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupId': ?groupId,
      'id': ?id,
      'name': ?name,
      'privateLinkServiceID': privateLinkServiceID,
      'requiredMembers': ?requiredMembers,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateLinkServiceID: pulumi.decodeInput(
        map['privateLinkServiceID'],
        pulumi.decodeString,
      ),
      requiredMembers: pulumi.decodeOptionalInput(
        map['requiredMembers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
