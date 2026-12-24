// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Encryption identity for the volume group.
class const EncryptionIdentityResponse({
  /// Resource identifier of the UserAssigned identity to be associated with server-side encryption on the volume group.
  final pulumi.Input<String?>? encryptionUserAssignedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionUserAssignedIdentity': ?encryptionUserAssignedIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionUserAssignedIdentity: pulumi.decodeOptionalInput(
        map['encryptionUserAssignedIdentity'],
        pulumi.decodeString,
      ),
    );
  }
}
