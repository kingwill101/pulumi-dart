// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edge_machine_remote_support_job_reported_properties_response.dart';
import 'error_detail_response.dart';

/// Properties for adding a server in the cluster.
class const EdgeMachineRemoteSupportJobPropertiesResponse({
  /// Remote support access level.
  required final pulumi.Input<String> accessLevel,

  /// Deployment mode to trigger job.
  final pulumi.Input<String?>? deploymentMode,

  /// The UTC date and time at which the job completed.
  required final pulumi.Input<String> endTimeUtc,

  /// error details.
  required final pulumi.Input<ErrorDetailResponse> error,

  /// Remote support expiration timestamp.
  required final pulumi.Input<String> expirationTimestamp,

  /// Unique, immutable job id.
  required final pulumi.Input<String> jobId,

  /// Job Type supported.
  /// Expected value is 'RemoteSupport'.
  required final pulumi.Input<String> jobType,

  /// Job provisioning state
  required final pulumi.Input<String> provisioningState,

  /// log collection job reported properties.
  required final pulumi.Input<
    EdgeMachineRemoteSupportJobReportedPropertiesResponse
  >
  reportedProperties,

  /// The UTC date and time at which the job started.
  required final pulumi.Input<String> startTimeUtc,

  /// Status of Edge device job.
  required final pulumi.Input<String> status,

  /// Remote support type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLevel': accessLevel,
      'deploymentMode': ?deploymentMode,
      'endTimeUtc': endTimeUtc,
      'error':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'expirationTimestamp': expirationTimestamp,
      'jobId': jobId,
      'jobType': jobType,
      'provisioningState': provisioningState,
      'reportedProperties':
          pulumi.Input.mapInputValue<
            EdgeMachineRemoteSupportJobReportedPropertiesResponse,
            Map<String, dynamic>
          >(reportedProperties, (value) => value.toMap()),
      'startTimeUtc': startTimeUtc,
      'status': status,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLevel: pulumi.decodeInput(map['accessLevel'], pulumi.decodeString),
      deploymentMode: pulumi.decodeOptionalInput(
        map['deploymentMode'],
        pulumi.decodeString,
      ),
      endTimeUtc: pulumi.decodeInput(map['endTimeUtc'], pulumi.decodeString),
      error: pulumi.decodeObjectInput(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      expirationTimestamp: pulumi.decodeInput(
        map['expirationTimestamp'],
        pulumi.decodeString,
      ),
      jobId: pulumi.decodeInput(map['jobId'], pulumi.decodeString),
      jobType: pulumi.decodeInput(map['jobType'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      reportedProperties: pulumi.decodeObjectInput(
        map['reportedProperties'],
        EdgeMachineRemoteSupportJobReportedPropertiesResponse.fromMap,
      ),
      startTimeUtc: pulumi.decodeInput(
        map['startTimeUtc'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
