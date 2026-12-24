// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_error_model_response.dart';
import 'identity_model_response.dart';
import 'vmware_migrate_agent_model_custom_properties_response.dart';

/// MigrateAgent model properties.
class const MigrateAgentModelPropertiesResponse({
  /// Identity model.
  final pulumi.Input<IdentityModelResponse?>? authenticationIdentity,

  /// Gets or sets the MigrateAgent correlation Id.
  required final pulumi.Input<String> correlationId,

  /// MigrateAgent model custom properties.
  final pulumi.Input<VMwareMigrateAgentModelCustomPropertiesResponse?>?
  customProperties,

  /// Gets or sets the list of health errors.
  required final pulumi.Input<List<HealthErrorModelResponse>> healthErrors,

  /// Gets or sets a value indicating whether MigrateAgent is responsive.
  required final pulumi.Input<bool> isResponsive,

  /// Gets or sets the time when last heartbeat was sent by the MigrateAgent.
  required final pulumi.Input<String> lastHeartbeat,

  /// Gets or sets the machine Id where MigrateAgent is running.
  final pulumi.Input<String?>? machineId,

  /// Gets or sets the machine name where MigrateAgent is running.
  final pulumi.Input<String?>? machineName,

  /// Gets or sets the provisioning state of the MigrateAgent.
  required final pulumi.Input<String> provisioningState,

  /// Gets or sets the MigrateAgent version.
  required final pulumi.Input<String> versionNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityModelResponse,
            Map<String, dynamic>
          >(authenticationIdentity, (value) => value.toMap()),
      'correlationId': correlationId,
      'customProperties':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareMigrateAgentModelCustomPropertiesResponse,
            Map<String, dynamic>
          >(customProperties, (value) => value.toMap()),
      'healthErrors':
          pulumi.Input.mapInputValue<
            List<HealthErrorModelResponse>,
            List<Map<String, dynamic>>
          >(
            healthErrors,
            (value) =>
                pulumi.Input.encodeList<
                  HealthErrorModelResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isResponsive': isResponsive,
      'lastHeartbeat': lastHeartbeat,
      'machineId': ?machineId,
      'machineName': ?machineName,
      'provisioningState': provisioningState,
      'versionNumber': versionNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationIdentity: pulumi.decodeOptionalObjectInput(
        map['authenticationIdentity'],
        IdentityModelResponse.fromMap,
      ),
      correlationId: pulumi.decodeInput(
        map['correlationId'],
        pulumi.decodeString,
      ),
      customProperties: pulumi.decodeOptionalObjectInput(
        map['customProperties'],
        VMwareMigrateAgentModelCustomPropertiesResponse.fromMap,
      ),
      healthErrors: pulumi.decodeInput(
        map['healthErrors'],
        (value) =>
            pulumi.decodeObjectList(value, HealthErrorModelResponse.fromMap),
      ),
      isResponsive: pulumi.decodeInput(map['isResponsive'], pulumi.decodeBool),
      lastHeartbeat: pulumi.decodeInput(
        map['lastHeartbeat'],
        pulumi.decodeString,
      ),
      machineId: pulumi.decodeOptionalInput(
        map['machineId'],
        pulumi.decodeString,
      ),
      machineName: pulumi.decodeOptionalInput(
        map['machineName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      versionNumber: pulumi.decodeInput(
        map['versionNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
