// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The details of the identity used for CMK
class const CmkKekIdentityResponse({
  /// Indicate that system assigned identity should be used. Mutually exclusive with 'userAssignedIdentity' field
  final pulumi.Input<bool?>? useSystemAssignedIdentity,

  /// The user assigned identity to be used to grant permissions in case the type of identity used is UserAssigned
  final pulumi.Input<String?>? userAssignedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'useSystemAssignedIdentity': ?useSystemAssignedIdentity,
      'userAssignedIdentity': ?userAssignedIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      useSystemAssignedIdentity: pulumi.decodeOptionalInput(
        map['useSystemAssignedIdentity'],
        pulumi.decodeBool,
      ),
      userAssignedIdentity: pulumi.decodeOptionalInput(
        map['userAssignedIdentity'],
        pulumi.decodeString,
      ),
    );
  }
}
