// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_entity_response.dart';

/// Details on principal, role name and crn pattern of a role binding
class const RoleBindingRecordResponse({
  /// A CRN that specifies the scope and resource patterns necessary for the role to bind
  final pulumi.Input<String?>? crnPattern,

  /// Id of the role binding
  final pulumi.Input<String?>? id,

  /// The type of the resource.
  final pulumi.Input<String?>? kind,

  /// Metadata of the record
  final pulumi.Input<MetadataEntityResponse?>? metadata,

  /// The principal User or Group to bind the role to
  final pulumi.Input<String?>? principal,

  /// The name of the role to bind to the principal
  final pulumi.Input<String?>? roleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crnPattern': ?crnPattern,
      'id': ?id,
      'kind': ?kind,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            MetadataEntityResponse,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'principal': ?principal,
      'roleName': ?roleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crnPattern: pulumi.decodeOptionalInput(
        map['crnPattern'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        MetadataEntityResponse.fromMap,
      ),
      principal: pulumi.decodeOptionalInput(
        map['principal'],
        pulumi.decodeString,
      ),
      roleName: pulumi.decodeOptionalInput(
        map['roleName'],
        pulumi.decodeString,
      ),
    );
  }
}
