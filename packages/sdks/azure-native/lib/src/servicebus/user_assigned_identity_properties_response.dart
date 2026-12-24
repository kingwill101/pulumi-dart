// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserAssignedIdentityPropertiesResponse({
  /// ARM ID of user Identity selected for encryption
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
