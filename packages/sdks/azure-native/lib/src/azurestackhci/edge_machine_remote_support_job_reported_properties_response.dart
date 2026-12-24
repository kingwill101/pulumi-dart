// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ece_action_status_response.dart';
import 'edge_machine_remote_support_node_settings_response.dart';
import 'remote_support_session_response.dart';

/// Represents the reported properties of a remote support job.
class const EdgeMachineRemoteSupportJobReportedPropertiesResponse({
  /// Deployment status of job.
  required final pulumi.Input<EceActionStatusResponse> deploymentStatus,

  /// Optional settings for configuring the node for remote support.
  required final pulumi.Input<EdgeMachineRemoteSupportNodeSettingsResponse>
  nodeSettings,

  /// The percentage of the job that is complete.
  required final pulumi.Input<int> percentComplete,

  /// Details of the remote support session.
  required final pulumi.Input<List<RemoteSupportSessionResponse>>
  sessionDetails,

  /// Validation status of job.
  required final pulumi.Input<EceActionStatusResponse> validationStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentStatus':
          pulumi.Input.mapInputValue<
            EceActionStatusResponse,
            Map<String, dynamic>
          >(deploymentStatus, (value) => value.toMap()),
      'nodeSettings':
          pulumi.Input.mapInputValue<
            EdgeMachineRemoteSupportNodeSettingsResponse,
            Map<String, dynamic>
          >(nodeSettings, (value) => value.toMap()),
      'percentComplete': percentComplete,
      'sessionDetails':
          pulumi.Input.mapInputValue<
            List<RemoteSupportSessionResponse>,
            List<Map<String, dynamic>>
          >(
            sessionDetails,
            (value) =>
                pulumi.Input.encodeList<
                  RemoteSupportSessionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'validationStatus':
          pulumi.Input.mapInputValue<
            EceActionStatusResponse,
            Map<String, dynamic>
          >(validationStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentStatus: pulumi.decodeObjectInput(
        map['deploymentStatus'],
        EceActionStatusResponse.fromMap,
      ),
      nodeSettings: pulumi.decodeObjectInput(
        map['nodeSettings'],
        EdgeMachineRemoteSupportNodeSettingsResponse.fromMap,
      ),
      percentComplete: pulumi.decodeInput(
        map['percentComplete'],
        pulumi.decodeInt,
      ),
      sessionDetails: pulumi.decodeInput(
        map['sessionDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          RemoteSupportSessionResponse.fromMap,
        ),
      ),
      validationStatus: pulumi.decodeObjectInput(
        map['validationStatus'],
        EceActionStatusResponse.fromMap,
      ),
    );
  }
}
