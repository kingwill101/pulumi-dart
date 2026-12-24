// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_error_response.dart';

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
