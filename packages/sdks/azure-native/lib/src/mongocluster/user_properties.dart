// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_role.dart';
import 'entra_identity_provider.dart';

/// Definition of Mongo user resource on a cluster.
class const UserProperties({
  /// The user's identity provider definition.
  final pulumi.Input<EntraIdentityProvider?>? identityProvider,

  /// Database roles that are assigned to the user.
  final pulumi.Input<List<DatabaseRole>?>? roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityProvider':
          ?pulumi.Input.mapOptionalInputValue<
            EntraIdentityProvider,
            Map<String, dynamic>
          >(identityProvider, (value) => value.toMap()),
      'roles':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseRole>,
            List<Map<String, dynamic>>
          >(
            roles,
            (value) =>
                pulumi.Input.encodeList<DatabaseRole, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityProvider: pulumi.decodeOptionalObjectInput(
        map['identityProvider'],
        EntraIdentityProvider.fromMap,
      ),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeObjectList(value, DatabaseRole.fromMap),
      ),
    );
  }
}
