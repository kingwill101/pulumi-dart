// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The data encryption properties of a cluster.
class const ServerGroupClusterDataEncryptionResponse({
  /// URI for the key in keyvault for data encryption of the primary server.
  final pulumi.Input<String?>? primaryKeyUri,

  /// Resource Id for the User assigned identity to be used for data encryption of the primary server.
  final pulumi.Input<String?>? primaryUserAssignedIdentityId,
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryKeyUri': ?primaryKeyUri,
      'primaryUserAssignedIdentityId': ?primaryUserAssignedIdentityId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryKeyUri: pulumi.decodeOptionalInput(
        map['primaryKeyUri'],
        pulumi.decodeString,
      ),
      primaryUserAssignedIdentityId: pulumi.decodeOptionalInput(
        map['primaryUserAssignedIdentityId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
