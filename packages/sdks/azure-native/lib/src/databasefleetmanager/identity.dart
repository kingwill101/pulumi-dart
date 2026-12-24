// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_identity.dart';

/// Database Identity.
class const Identity({
  /// The federated client id for the SQL Database. It is used for cross tenant CMK scenario.
  final pulumi.Input<String?>? federatedClientId,

  /// Identity type of the main principal.
  final pulumi.Input<dynamic>? identityType,

  /// User identity ids
  final pulumi.Input<List<DatabaseIdentity>?>? userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'federatedClientId': ?federatedClientId,
      'identityType': ?identityType,
      'userAssignedIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseIdentity>,
            List<Map<String, dynamic>>
          >(
            userAssignedIdentities,
            (value) =>
                pulumi.Input.encodeList<DatabaseIdentity, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      federatedClientId: pulumi.decodeOptionalInput(
        map['federatedClientId'],
        pulumi.decodeString,
      ),
      identityType: pulumi.decodeOptionalInput(
        map['identityType'],
        (value) => value,
      ),
      userAssignedIdentities: pulumi.decodeOptionalInput(
        map['userAssignedIdentities'],
        (value) => pulumi.decodeObjectList(value, DatabaseIdentity.fromMap),
      ),
    );
  }
}
