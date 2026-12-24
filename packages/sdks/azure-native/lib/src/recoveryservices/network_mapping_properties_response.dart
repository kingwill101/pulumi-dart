// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network Mapping Properties.
class const NetworkMappingPropertiesResponse({
  /// The fabric specific settings.
  final pulumi.Input<dynamic>? fabricSpecificSettings,

  /// The primary fabric friendly name.
  final pulumi.Input<String?>? primaryFabricFriendlyName,

  /// The primary network friendly name.
  final pulumi.Input<String?>? primaryNetworkFriendlyName,

  /// The primary network id for network mapping.
  final pulumi.Input<String?>? primaryNetworkId,

  /// The recovery fabric ARM id.
  final pulumi.Input<String?>? recoveryFabricArmId,

  /// The recovery fabric friendly name.
  final pulumi.Input<String?>? recoveryFabricFriendlyName,

  /// The recovery network friendly name.
  final pulumi.Input<String?>? recoveryNetworkFriendlyName,

  /// The recovery network id for network mapping.
  final pulumi.Input<String?>? recoveryNetworkId,

  /// The pairing state for network mapping.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricSpecificSettings': ?fabricSpecificSettings,
      'primaryFabricFriendlyName': ?primaryFabricFriendlyName,
      'primaryNetworkFriendlyName': ?primaryNetworkFriendlyName,
      'primaryNetworkId': ?primaryNetworkId,
      'recoveryFabricArmId': ?recoveryFabricArmId,
      'recoveryFabricFriendlyName': ?recoveryFabricFriendlyName,
      'recoveryNetworkFriendlyName': ?recoveryNetworkFriendlyName,
      'recoveryNetworkId': ?recoveryNetworkId,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricSpecificSettings: pulumi.decodeOptionalInput(
        map['fabricSpecificSettings'],
        (value) => value,
      ),
      primaryFabricFriendlyName: pulumi.decodeOptionalInput(
        map['primaryFabricFriendlyName'],
        pulumi.decodeString,
      ),
      primaryNetworkFriendlyName: pulumi.decodeOptionalInput(
        map['primaryNetworkFriendlyName'],
        pulumi.decodeString,
      ),
      primaryNetworkId: pulumi.decodeOptionalInput(
        map['primaryNetworkId'],
        pulumi.decodeString,
      ),
      recoveryFabricArmId: pulumi.decodeOptionalInput(
        map['recoveryFabricArmId'],
        pulumi.decodeString,
      ),
      recoveryFabricFriendlyName: pulumi.decodeOptionalInput(
        map['recoveryFabricFriendlyName'],
        pulumi.decodeString,
      ),
      recoveryNetworkFriendlyName: pulumi.decodeOptionalInput(
        map['recoveryNetworkFriendlyName'],
        pulumi.decodeString,
      ),
      recoveryNetworkId: pulumi.decodeOptionalInput(
        map['recoveryNetworkId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
