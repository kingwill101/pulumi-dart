// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_identity_properties_response.dart';

/// The properties of landing zone registration resource type.
class const LandingZoneRegistrationResourcePropertiesResponse({
  /// The resource id of the associated landing zone configuration.
  required final pulumi.Input<String> existingLandingZoneConfigurationId,

  /// The resource id of the top level management group
  required final pulumi.Input<String> existingTopLevelMgId,

  /// The managed identity to be assigned to this landing zone registration.
  final pulumi.Input<ManagedIdentityPropertiesResponse?>? managedIdentity,

  /// The state that reflects the current stage in the creation, updating, or deletion process of the landing zone registration resource type.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'existingLandingZoneConfigurationId': existingLandingZoneConfigurationId,
      'existingTopLevelMgId': existingTopLevelMgId,
      'managedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedIdentityPropertiesResponse,
            Map<String, dynamic>
          >(managedIdentity, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      existingLandingZoneConfigurationId: pulumi.decodeInput(
        map['existingLandingZoneConfigurationId'],
        pulumi.decodeString,
      ),
      existingTopLevelMgId: pulumi.decodeInput(
        map['existingTopLevelMgId'],
        pulumi.decodeString,
      ),
      managedIdentity: pulumi.decodeOptionalObjectInput(
        map['managedIdentity'],
        ManagedIdentityPropertiesResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
