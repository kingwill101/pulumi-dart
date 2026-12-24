// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_error_model_response.dart';
import 'identity_model_response.dart';
import 'vmware_dra_model_custom_properties_response.dart';

/// Dra model properties.
class const DraModelPropertiesResponse({
  /// Identity model.
  required final pulumi.Input<IdentityModelResponse> authenticationIdentity,

  /// Gets or sets the Dra correlation Id.
  required final pulumi.Input<String> correlationId,

  /// Dra model custom properties.
  required final pulumi.Input<VMwareDraModelCustomPropertiesResponse>
  customProperties,

  /// Gets or sets the list of health errors.
  required final pulumi.Input<List<HealthErrorModelResponse>> healthErrors,

  /// Gets or sets a value indicating whether Dra is responsive.
  required final pulumi.Input<bool> isResponsive,

  /// Gets or sets the time when last heartbeat was sent by the Dra.
  required final pulumi.Input<String> lastHeartbeat,

  /// Gets or sets the machine Id where Dra is running.
  required final pulumi.Input<String> machineId,

  /// Gets or sets the machine name where Dra is running.
  required final pulumi.Input<String> machineName,

  /// Gets or sets the provisioning state of the Dra.
  required final pulumi.Input<String> provisioningState,

  /// Identity model.
  required final pulumi.Input<IdentityModelResponse> resourceAccessIdentity,

  /// Gets or sets the Dra version.
  required final pulumi.Input<String> versionNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationIdentity':
          pulumi.Input.mapInputValue<
            IdentityModelResponse,
            Map<String, dynamic>
          >(authenticationIdentity, (value) => value.toMap()),
      'correlationId': correlationId,
      'customProperties':
          pulumi.Input.mapInputValue<
            VMwareDraModelCustomPropertiesResponse,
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
      'machineId': machineId,
      'machineName': machineName,
      'provisioningState': provisioningState,
      'resourceAccessIdentity':
          pulumi.Input.mapInputValue<
            IdentityModelResponse,
            Map<String, dynamic>
          >(resourceAccessIdentity, (value) => value.toMap()),
      'versionNumber': versionNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationIdentity: pulumi.decodeObjectInput(
        map['authenticationIdentity'],
        IdentityModelResponse.fromMap,
      ),
      correlationId: pulumi.decodeInput(
        map['correlationId'],
        pulumi.decodeString,
      ),
      customProperties: pulumi.decodeObjectInput(
        map['customProperties'],
        VMwareDraModelCustomPropertiesResponse.fromMap,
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
      machineId: pulumi.decodeInput(map['machineId'], pulumi.decodeString),
      machineName: pulumi.decodeInput(map['machineName'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceAccessIdentity: pulumi.decodeObjectInput(
        map['resourceAccessIdentity'],
        IdentityModelResponse.fromMap,
      ),
      versionNumber: pulumi.decodeInput(
        map['versionNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
