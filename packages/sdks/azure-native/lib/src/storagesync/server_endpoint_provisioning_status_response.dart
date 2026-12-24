// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_endpoint_provisioning_step_status_response.dart';

/// Server endpoint provisioning status information
class const ServerEndpointProvisioningStatusResponse({
  /// Server Endpoint provisioning status
  required final pulumi.Input<String> provisioningStatus,

  /// Provisioning Step status information for each step in the provisioning process
  required final pulumi.Input<
    List<ServerEndpointProvisioningStepStatusResponse>
  >
  provisioningStepStatuses,

  /// Server Endpoint provisioning type
  required final pulumi.Input<String> provisioningType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningStatus': provisioningStatus,
      'provisioningStepStatuses':
          pulumi.Input.mapInputValue<
            List<ServerEndpointProvisioningStepStatusResponse>,
            List<Map<String, dynamic>>
          >(
            provisioningStepStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  ServerEndpointProvisioningStepStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningType': provisioningType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningStatus: pulumi.decodeInput(
        map['provisioningStatus'],
        pulumi.decodeString,
      ),
      provisioningStepStatuses: pulumi.decodeInput(
        map['provisioningStepStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          ServerEndpointProvisioningStepStatusResponse.fromMap,
        ),
      ),
      provisioningType: pulumi.decodeInput(
        map['provisioningType'],
        pulumi.decodeString,
      ),
    );
  }
}
