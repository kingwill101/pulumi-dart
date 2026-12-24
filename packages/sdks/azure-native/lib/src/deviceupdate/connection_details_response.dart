// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Private endpoint connection proxy object properties.
class const ConnectionDetailsResponse({
  /// Group ID.
  required final pulumi.Input<String> groupId,

  /// Connection details ID.
  required final pulumi.Input<String> id,

  /// Link ID.
  required final pulumi.Input<String> linkIdentifier,

  /// Member name.
  required final pulumi.Input<String> memberName,

  /// Private IP address.
  required final pulumi.Input<String> privateIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupId': groupId,
      'id': id,
      'linkIdentifier': linkIdentifier,
      'memberName': memberName,
      'privateIpAddress': privateIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      linkIdentifier: pulumi.decodeInput(
        map['linkIdentifier'],
        pulumi.decodeString,
      ),
      memberName: pulumi.decodeInput(map['memberName'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
