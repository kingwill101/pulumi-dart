// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edge_machine_collect_log_job_reported_properties_response.dart';
import 'error_detail_response.dart';

/// Properties for pausing a server in the cluster.
class const EdgeMachineCollectLogJobPropertiesResponse({
  /// Deployment mode to trigger job.
  final pulumi.Input<String?>? deploymentMode,

  /// The UTC date and time at which the job completed.
  required final pulumi.Input<String> endTimeUtc,

  /// error details.
  required final pulumi.Input<ErrorDetailResponse> error,

  /// From date for log collection.
  required final pulumi.Input<String> fromDate,

  /// Unique, immutable job id.
  required final pulumi.Input<String> jobId,

  /// Job Type supported.
  /// Expected value is 'CollectLog'.
  required final pulumi.Input<String> jobType,

  /// To date for log collection.
  required final pulumi.Input<String> lastLogGenerated,

  /// Job provisioning state
  required final pulumi.Input<String> provisioningState,

  /// log collection job reported properties.
  required final pulumi.Input<
    EdgeMachineCollectLogJobReportedPropertiesResponse
  >
  reportedProperties,

  /// The UTC date and time at which the job started.
  required final pulumi.Input<String> startTimeUtc,

  /// Status of Edge device job.
  required final pulumi.Input<String> status,

  /// To date for log collection.
  required final pulumi.Input<String> toDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentMode': ?deploymentMode,
      'endTimeUtc': endTimeUtc,
      'error':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'fromDate': fromDate,
      'jobId': jobId,
      'jobType': jobType,
      'lastLogGenerated': lastLogGenerated,
      'provisioningState': provisioningState,
      'reportedProperties':
          pulumi.Input.mapInputValue<
            EdgeMachineCollectLogJobReportedPropertiesResponse,
            Map<String, dynamic>
          >(reportedProperties, (value) => value.toMap()),
      'startTimeUtc': startTimeUtc,
      'status': status,
      'toDate': toDate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentMode: pulumi.decodeOptionalInput(
        map['deploymentMode'],
        pulumi.decodeString,
      ),
      endTimeUtc: pulumi.decodeInput(map['endTimeUtc'], pulumi.decodeString),
      error: pulumi.decodeObjectInput(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      fromDate: pulumi.decodeInput(map['fromDate'], pulumi.decodeString),
      jobId: pulumi.decodeInput(map['jobId'], pulumi.decodeString),
      jobType: pulumi.decodeInput(map['jobType'], pulumi.decodeString),
      lastLogGenerated: pulumi.decodeInput(
        map['lastLogGenerated'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      reportedProperties: pulumi.decodeObjectInput(
        map['reportedProperties'],
        EdgeMachineCollectLogJobReportedPropertiesResponse.fromMap,
      ),
      startTimeUtc: pulumi.decodeInput(
        map['startTimeUtc'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      toDate: pulumi.decodeInput(map['toDate'], pulumi.decodeString),
    );
  }
}
