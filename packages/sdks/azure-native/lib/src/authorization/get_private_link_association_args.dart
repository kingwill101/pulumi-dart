// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_private_link_association_args_doc}
/// Arguments for getPrivateLinkAssociation.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_private_link_association_args_doc}
class const GetPrivateLinkAssociationArgs({
  /// The management group ID.
  required final pulumi.Input<String> groupId,

  /// The ID of the PLA
  required final pulumi.Input<String> plaId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupId': groupId, 'plaId': plaId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      plaId: pulumi.decodeInput(map['plaId'], pulumi.decodeString),
    );
  }
}
