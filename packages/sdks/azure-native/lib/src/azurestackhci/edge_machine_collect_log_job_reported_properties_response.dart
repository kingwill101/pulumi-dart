// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ece_action_status_response.dart';
import 'log_collection_job_session_response.dart';

/// Represents the reported properties of a log collection job.
class const EdgeMachineCollectLogJobReportedPropertiesResponse({
  /// Deployment status of job.
  required final pulumi.Input<EceActionStatusResponse> deploymentStatus,

  /// Details of the log collection session.
  required final pulumi.Input<List<LogCollectionJobSessionResponse>>
  logCollectionSessionDetails,

  /// The percentage of the job that is complete.
  required final pulumi.Input<int> percentComplete,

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
      'logCollectionSessionDetails':
          pulumi.Input.mapInputValue<
            List<LogCollectionJobSessionResponse>,
            List<Map<String, dynamic>>
          >(
            logCollectionSessionDetails,
            (value) =>
                pulumi.Input.encodeList<
                  LogCollectionJobSessionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'percentComplete': percentComplete,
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
      logCollectionSessionDetails: pulumi.decodeInput(
        map['logCollectionSessionDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          LogCollectionJobSessionResponse.fromMap,
        ),
      ),
      percentComplete: pulumi.decodeInput(
        map['percentComplete'],
        pulumi.decodeInt,
      ),
      validationStatus: pulumi.decodeObjectInput(
        map['validationStatus'],
        EceActionStatusResponse.fromMap,
      ),
    );
  }
}
