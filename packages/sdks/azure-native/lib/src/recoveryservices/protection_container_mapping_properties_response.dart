import 'package:pulumi/pulumi.dart' as pulumi;

import 'a2_aprotection_container_mapping_details_response.dart';
import 'health_error_response.dart';
import 'in_mage_rcm_protection_container_mapping_details_response.dart';
import 'vmware_cbt_protection_container_mapping_details_response.dart';

/// Protection container mapping properties.
class const ProtectionContainerMappingPropertiesResponse({
  /// Health of pairing.
  final pulumi.Input<String?>? health,

  /// Health error.
  final pulumi.Input<List<HealthErrorResponse>?>? healthErrorDetails,

  /// Friendly name of replication policy.
  final pulumi.Input<String?>? policyFriendlyName,

  /// Policy ARM Id.
  final pulumi.Input<String?>? policyId,

  /// Provider specific provider details.
  final pulumi.Input<dynamic>? providerSpecificDetails,

  /// Friendly name of source fabric.
  final pulumi.Input<String?>? sourceFabricFriendlyName,

  /// Friendly name of source protection container.
  final pulumi.Input<String?>? sourceProtectionContainerFriendlyName,

  /// Association Status.
  final pulumi.Input<String?>? state,

  /// Friendly name of target fabric.
  final pulumi.Input<String?>? targetFabricFriendlyName,

  /// Friendly name of paired container.
  final pulumi.Input<String?>? targetProtectionContainerFriendlyName,

  /// Paired protection container ARM ID.
  final pulumi.Input<String?>? targetProtectionContainerId,
}) {
  /// Typed view of [providerSpecificDetails].
  pulumi.Output<
    ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnion?
  >?
  get providerSpecificDetailsValue => switch (providerSpecificDetails) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnion?
      >(
        input,
        (value) => value == null
            ? null
            : ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'health': ?health,
      'healthErrorDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<HealthErrorResponse>,
            List<Map<String, dynamic>>
          >(
            healthErrorDetails,
            (value) =>
                pulumi.Input.encodeList<
                  HealthErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policyFriendlyName': ?policyFriendlyName,
      'policyId': ?policyId,
      'providerSpecificDetails': ?providerSpecificDetails,
      'sourceFabricFriendlyName': ?sourceFabricFriendlyName,
      'sourceProtectionContainerFriendlyName':
          ?sourceProtectionContainerFriendlyName,
      'state': ?state,
      'targetFabricFriendlyName': ?targetFabricFriendlyName,
      'targetProtectionContainerFriendlyName':
          ?targetProtectionContainerFriendlyName,
      'targetProtectionContainerId': ?targetProtectionContainerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      health: pulumi.decodeOptionalInput(map['health'], pulumi.decodeString),
      healthErrorDetails: pulumi.decodeOptionalInput(
        map['healthErrorDetails'],
        (value) => pulumi.decodeObjectList(value, HealthErrorResponse.fromMap),
      ),
      policyFriendlyName: pulumi.decodeOptionalInput(
        map['policyFriendlyName'],
        pulumi.decodeString,
      ),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      providerSpecificDetails: pulumi.decodeOptionalInput(
        map['providerSpecificDetails'],
        (value) => value,
      ),
      sourceFabricFriendlyName: pulumi.decodeOptionalInput(
        map['sourceFabricFriendlyName'],
        pulumi.decodeString,
      ),
      sourceProtectionContainerFriendlyName: pulumi.decodeOptionalInput(
        map['sourceProtectionContainerFriendlyName'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      targetFabricFriendlyName: pulumi.decodeOptionalInput(
        map['targetFabricFriendlyName'],
        pulumi.decodeString,
      ),
      targetProtectionContainerFriendlyName: pulumi.decodeOptionalInput(
        map['targetProtectionContainerFriendlyName'],
        pulumi.decodeString,
      ),
      targetProtectionContainerId: pulumi.decodeOptionalInput(
        map['targetProtectionContainerId'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnion
    item =>
      item,
    A2AProtectionContainerMappingDetailsResponse item =>
      ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnionAsA2AProtectionContainerMappingDetailsResponse(
        item,
      ),
    InMageRcmProtectionContainerMappingDetailsResponse item =>
      ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnionAsInMageRcmProtectionContainerMappingDetailsResponse(
        item,
      ),
    VMwareCbtProtectionContainerMappingDetailsResponse item =>
      ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnionAsVMwareCbtProtectionContainerMappingDetailsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'A2A' =>
      ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnionAsA2AProtectionContainerMappingDetailsResponse(
        A2AProtectionContainerMappingDetailsResponse.fromMap(map),
      ),
    'InMageRcm' =>
      ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnionAsInMageRcmProtectionContainerMappingDetailsResponse(
        InMageRcmProtectionContainerMappingDetailsResponse.fromMap(map),
      ),
    'VMwareCbt' =>
      ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnionAsVMwareCbtProtectionContainerMappingDetailsResponse(
        VMwareCbtProtectionContainerMappingDetailsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnion discriminator',
    ),
  };
}

final class const ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnionAsA2AProtectionContainerMappingDetailsResponse(
  final A2AProtectionContainerMappingDetailsResponse value,
) extends
    ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'instanceType': 'A2A', ...value.toMap()};
}

final class const ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnionAsInMageRcmProtectionContainerMappingDetailsResponse(
  final InMageRcmProtectionContainerMappingDetailsResponse value,
) extends
    ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'InMageRcm',
    ...value.toMap(),
  };
}

final class const ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnionAsVMwareCbtProtectionContainerMappingDetailsResponse(
  final VMwareCbtProtectionContainerMappingDetailsResponse value,
) extends
    ProtectionContainerMappingPropertiesResponseProviderSpecificDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'VMwareCbt',
    ...value.toMap(),
  };
}
