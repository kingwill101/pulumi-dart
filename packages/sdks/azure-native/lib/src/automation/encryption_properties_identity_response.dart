// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// User identity used for CMK.
class const EncryptionPropertiesIdentityResponse({
  /// The user identity used for CMK. It will be an ARM resource id in the form: '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.ManagedIdentity/userAssignedIdentities/{identityName}'.
  final pulumi.Input<dynamic>? userAssignedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'userAssignedIdentity': ?userAssignedIdentity};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userAssignedIdentity: pulumi.decodeOptionalInput(
        map['userAssignedIdentity'],
        (value) => value,
      ),
    );
  }
}
