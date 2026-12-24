// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A2A Network Mapping fabric specific settings.
class const AzureToAzureNetworkMappingSettingsResponse({
  /// Gets the Instance type.
  /// Expected value is 'AzureToAzure'.
  required final pulumi.Input<String> instanceType,

  /// The primary fabric location.
  final pulumi.Input<String?>? primaryFabricLocation,

  /// The recovery fabric location.
  final pulumi.Input<String?>? recoveryFabricLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceType': instanceType,
      'primaryFabricLocation': ?primaryFabricLocation,
      'recoveryFabricLocation': ?recoveryFabricLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      primaryFabricLocation: pulumi.decodeOptionalInput(
        map['primaryFabricLocation'],
        pulumi.decodeString,
      ),
      recoveryFabricLocation: pulumi.decodeOptionalInput(
        map['recoveryFabricLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
