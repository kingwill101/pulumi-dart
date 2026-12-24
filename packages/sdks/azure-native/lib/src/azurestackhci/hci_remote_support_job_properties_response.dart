// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'remote_support_job_reported_properties_response.dart';

/// Represents the properties of a remote support job for HCI.
class const HciRemoteSupportJobPropertiesResponse({
  /// Remote support access level.
  required final pulumi.Input<String> accessLevel,

  /// Deployment mode to trigger job.
  final pulumi.Input<String?>? deploymentMode,

  /// The UTC date and time at which the job completed.
  required final pulumi.Input<String> endTimeUtc,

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
  required final pulumi.Input<RemoteSupportJobReportedPropertiesResponse>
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
      'expirationTimestamp': expirationTimestamp,
      'jobId': jobId,
      'jobType': jobType,
      'provisioningState': provisioningState,
      'reportedProperties':
          pulumi.Input.mapInputValue<
            RemoteSupportJobReportedPropertiesResponse,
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
        RemoteSupportJobReportedPropertiesResponse.fromMap,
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
