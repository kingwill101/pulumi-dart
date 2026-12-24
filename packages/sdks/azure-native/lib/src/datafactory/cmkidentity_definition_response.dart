// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed Identity used for CMK.
class const CMKIdentityDefinitionResponse({
  /// The resource id of the user assigned identity to authenticate to customer's key vault.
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
