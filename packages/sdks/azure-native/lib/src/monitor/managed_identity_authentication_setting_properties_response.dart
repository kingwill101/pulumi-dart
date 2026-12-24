// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Authentication setting properties for Azure Managed Identity
class const ManagedIdentityAuthenticationSettingPropertiesResponse({
  /// Supported kinds of authentication settings as discriminator
  /// Expected value is 'ManagedIdentity'.
  required final pulumi.Input<String> authenticationKind,

  /// Display name
  final pulumi.Input<String?>? displayName,

  /// Name of the managed identity to use. Either 'SystemAssigned' or the resourceId of a user-assigned identity.
  required final pulumi.Input<String> managedIdentityName,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationKind': authenticationKind,
      'displayName': ?displayName,
      'managedIdentityName': managedIdentityName,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationKind: pulumi.decodeInput(
        map['authenticationKind'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      managedIdentityName: pulumi.decodeInput(
        map['managedIdentityName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
