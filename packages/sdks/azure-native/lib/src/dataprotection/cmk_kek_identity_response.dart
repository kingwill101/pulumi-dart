// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The details of the managed identity used for CMK
class const CmkKekIdentityResponse({
  /// The managed identity to be used which has access permissions to the Key Vault. Provide a value here in case identity types: 'UserAssigned' only.
  final pulumi.Input<String?>? identityId,

  /// The identity type. 'SystemAssigned' and 'UserAssigned' are mutually exclusive. 'SystemAssigned' will use implicitly created managed identity.
  final pulumi.Input<String?>? identityType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityId': ?identityId,
      'identityType': ?identityType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityId: pulumi.decodeOptionalInput(
        map['identityId'],
        pulumi.decodeString,
      ),
      identityType: pulumi.decodeOptionalInput(
        map['identityType'],
        pulumi.decodeString,
      ),
    );
  }
}
