// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_role_response.dart';
import 'entra_identity_provider_response.dart';

/// Definition of Mongo user resource on a cluster.
class const UserPropertiesResponse({
  /// The user's identity provider definition.
  final pulumi.Input<EntraIdentityProviderResponse?>? identityProvider,

  /// The provisioning state of the user.
  required final pulumi.Input<String> provisioningState,

  /// Database roles that are assigned to the user.
  final pulumi.Input<List<DatabaseRoleResponse>?>? roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityProvider':
          ?pulumi.Input.mapOptionalInputValue<
            EntraIdentityProviderResponse,
            Map<String, dynamic>
          >(identityProvider, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'roles':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseRoleResponse>,
            List<Map<String, dynamic>>
          >(
            roles,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseRoleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityProvider: pulumi.decodeOptionalObjectInput(
        map['identityProvider'],
        EntraIdentityProviderResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeObjectList(value, DatabaseRoleResponse.fromMap),
      ),
    );
  }
}
