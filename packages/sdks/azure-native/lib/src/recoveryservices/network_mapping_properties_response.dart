import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_to_azure_network_mapping_settings_response.dart';
import 'vmm_to_azure_network_mapping_settings_response.dart';
import 'vmm_to_vmm_network_mapping_settings_response.dart';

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
  /// Typed view of [fabricSpecificSettings].
  pulumi.Output<NetworkMappingPropertiesResponseFabricSpecificSettingsUnion?>?
  get fabricSpecificSettingsValue => switch (fabricSpecificSettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        NetworkMappingPropertiesResponseFabricSpecificSettingsUnion?
      >(
        input,
        (value) => value == null
            ? null
            : NetworkMappingPropertiesResponseFabricSpecificSettingsUnion.fromValue(
                value,
              ),
      ),
  };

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

/// Typed variants selected by the 'instanceType' wire property.
sealed class NetworkMappingPropertiesResponseFabricSpecificSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    NetworkMappingPropertiesResponseFabricSpecificSettingsUnion item => item,
    AzureToAzureNetworkMappingSettingsResponse item =>
      NetworkMappingPropertiesResponseFabricSpecificSettingsUnionAsAzureToAzureNetworkMappingSettingsResponse(
        item,
      ),
    VmmToAzureNetworkMappingSettingsResponse item =>
      NetworkMappingPropertiesResponseFabricSpecificSettingsUnionAsVmmToAzureNetworkMappingSettingsResponse(
        item,
      ),
    VmmToVmmNetworkMappingSettingsResponse item =>
      NetworkMappingPropertiesResponseFabricSpecificSettingsUnionAsVmmToVmmNetworkMappingSettingsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      NetworkMappingPropertiesResponseFabricSpecificSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid NetworkMappingPropertiesResponseFabricSpecificSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'AzureToAzure' =>
      NetworkMappingPropertiesResponseFabricSpecificSettingsUnionAsAzureToAzureNetworkMappingSettingsResponse(
        AzureToAzureNetworkMappingSettingsResponse.fromMap(map),
      ),
    'VmmToAzure' =>
      NetworkMappingPropertiesResponseFabricSpecificSettingsUnionAsVmmToAzureNetworkMappingSettingsResponse(
        VmmToAzureNetworkMappingSettingsResponse.fromMap(map),
      ),
    'VmmToVmm' =>
      NetworkMappingPropertiesResponseFabricSpecificSettingsUnionAsVmmToVmmNetworkMappingSettingsResponse(
        VmmToVmmNetworkMappingSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown NetworkMappingPropertiesResponseFabricSpecificSettingsUnion discriminator',
    ),
  };
}

final class const NetworkMappingPropertiesResponseFabricSpecificSettingsUnionAsAzureToAzureNetworkMappingSettingsResponse(
  final AzureToAzureNetworkMappingSettingsResponse value,
) extends NetworkMappingPropertiesResponseFabricSpecificSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'AzureToAzure',
    ...value.toMap(),
  };
}

final class const NetworkMappingPropertiesResponseFabricSpecificSettingsUnionAsVmmToAzureNetworkMappingSettingsResponse(
  final VmmToAzureNetworkMappingSettingsResponse value,
) extends NetworkMappingPropertiesResponseFabricSpecificSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'VmmToAzure',
    ...value.toMap(),
  };
}

final class const NetworkMappingPropertiesResponseFabricSpecificSettingsUnionAsVmmToVmmNetworkMappingSettingsResponse(
  final VmmToVmmNetworkMappingSettingsResponse value,
) extends NetworkMappingPropertiesResponseFabricSpecificSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'VmmToVmm',
    ...value.toMap(),
  };
}
