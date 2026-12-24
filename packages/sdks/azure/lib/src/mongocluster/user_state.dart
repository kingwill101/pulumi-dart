// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_role.dart';

/// Input properties used for looking up and filtering User resources.
class const UserState({
  /// The identity provider type for the Mongo Cluster User. The only possible value is `MicrosoftEntraID`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? identityProviderType,

  /// The ID of the Mongo Cluster where the User should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? mongoClusterId,

  /// The Object ID of the Entra ID User or Service Principal. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? objectId,

  /// The principal type for the Mongo Cluster User. Possible values are `user` and `servicePrincipal`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? principalType,

  /// One or more `role` blocks as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<List<UserRole>?>? roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityProviderType': ?identityProviderType,
      'mongoClusterId': ?mongoClusterId,
      'objectId': ?objectId,
      'principalType': ?principalType,
      'roles':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserRole>,
            List<Map<String, dynamic>>
          >(
            roles,
            (value) => pulumi.Input.encodeList<UserRole, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityProviderType: pulumi.decodeOptionalInput(
        map['identityProviderType'],
        pulumi.decodeString,
      ),
      mongoClusterId: pulumi.decodeOptionalInput(
        map['mongoClusterId'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      principalType: pulumi.decodeOptionalInput(
        map['principalType'],
        pulumi.decodeString,
      ),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeObjectList(value, UserRole.fromMap),
      ),
    );
  }
}
