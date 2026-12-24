// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_product_access_group_default_iam_role_config.dart';
import 'data_product_access_group_principal.dart';

class const DataProductAccessGroup({
  /// Configuration for the default IAM role associated with the access group.
  /// Structure is documented below.
  final pulumi.Input<DataProductAccessGroupDefaultIamRoleConfig?>?
  defaultIamRoleConfig,

  /// Description of the access group.
  final pulumi.Input<String?>? description,

  /// User friendly display name.
  required final pulumi.Input<String> displayName,

  /// Unique identifier of the access group.
  required final pulumi.Input<String> groupId,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> id,

  /// The principal entity.
  /// Structure is documented below.
  required final pulumi.Input<DataProductAccessGroupPrincipal> principal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultIamRoleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataProductAccessGroupDefaultIamRoleConfig,
            Map<String, dynamic>
          >(defaultIamRoleConfig, (value) => value.toMap()),
      'description': ?description,
      'displayName': displayName,
      'groupId': groupId,
      'id': id,
      'principal':
          pulumi.Input.mapInputValue<
            DataProductAccessGroupPrincipal,
            Map<String, dynamic>
          >(principal, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultIamRoleConfig: pulumi.decodeOptionalObjectInput(
        map['defaultIamRoleConfig'],
        DataProductAccessGroupDefaultIamRoleConfig.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      principal: pulumi.decodeObjectInput(
        map['principal'],
        DataProductAccessGroupPrincipal.fromMap,
      ),
    );
  }
}
