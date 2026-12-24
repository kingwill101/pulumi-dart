// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_link_association_properties.dart';

/// {@template pulumi_authorization_private_link_association_args_doc}
/// The set of arguments for PrivateLinkAssociation.
/// {@endtemplate}
/// {@macro pulumi_authorization_private_link_association_args_doc}
class const PrivateLinkAssociationArgs({
  /// The management group ID.
  required final pulumi.Input<String> groupId,

  /// The ID of the PLA
  final pulumi.Input<String?>? plaId,

  /// The properties of the PrivateLinkAssociation.
  final pulumi.Input<PrivateLinkAssociationProperties?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupId': groupId,
      'plaId': ?plaId,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkAssociationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      plaId: pulumi.decodeOptionalInput(map['plaId'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        PrivateLinkAssociationProperties.fromMap,
      ),
    );
  }
}
