// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_identity_properties.dart';

/// The properties of landing zone registration resource type.
class const LandingZoneRegistrationResourceProperties({
  /// The resource id of the associated landing zone configuration.
  required final pulumi.Input<String> existingLandingZoneConfigurationId,

  /// The resource id of the top level management group
  required final pulumi.Input<String> existingTopLevelMgId,

  /// The managed identity to be assigned to this landing zone registration.
  final pulumi.Input<ManagedIdentityProperties?>? managedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'existingLandingZoneConfigurationId': existingLandingZoneConfigurationId,
      'existingTopLevelMgId': existingTopLevelMgId,
      'managedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedIdentityProperties,
            Map<String, dynamic>
          >(managedIdentity, (value) => value.toMap()),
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
        ManagedIdentityProperties.fromMap,
      ),
    );
  }
}
