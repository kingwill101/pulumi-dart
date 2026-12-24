// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of the Managed identity.
class const ManagedIdentityResponse({
  /// The user assigned identity.
  final pulumi.Input<String?>? userAssignedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'userAssignedIdentity': ?userAssignedIdentity};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userAssignedIdentity: pulumi.decodeOptionalInput(
        map['userAssignedIdentity'],
        pulumi.decodeString,
      ),
    );
  }
}
