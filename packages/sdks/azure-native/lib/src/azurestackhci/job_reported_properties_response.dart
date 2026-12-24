// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ece_action_status_response.dart';

/// Reported Properties for job triggered from cloud.
class const JobReportedPropertiesResponse({
  /// Deployment status of job.
  required final pulumi.Input<EceActionStatusResponse> deploymentStatus,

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
