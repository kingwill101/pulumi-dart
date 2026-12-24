// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'download_request_response.dart';
import 'error_detail_response.dart';
import 'provision_os_reported_properties_response.dart';

/// Represents the properties of Download Os job.
class const DownloadOsJobPropertiesResponse({
  /// Deployment mode to trigger job.
  final pulumi.Input<String?>? deploymentMode,

  /// Download OS request.
  required final pulumi.Input<DownloadRequestResponse> downloadRequest,

  /// The UTC date and time at which the job completed.
  required final pulumi.Input<String> endTimeUtc,

  /// error details.
  required final pulumi.Input<ErrorDetailResponse> error,

  /// Unique, immutable job id.
  required final pulumi.Input<String> jobId,

  /// Job Type supported.
  /// Expected value is 'DownloadOs'.
  required final pulumi.Input<String> jobType,

  /// Job provisioning state
  required final pulumi.Input<String> provisioningState,

  /// Reported Properties for Download Os job
  final pulumi.Input<ProvisionOsReportedPropertiesResponse?>?
  reportedProperties,

  /// The UTC date and time at which the job started.
  required final pulumi.Input<String> startTimeUtc,

  /// Status of Edge device job.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentMode': ?deploymentMode,
      'downloadRequest':
          pulumi.Input.mapInputValue<
            DownloadRequestResponse,
            Map<String, dynamic>
          >(downloadRequest, (value) => value.toMap()),
      'endTimeUtc': endTimeUtc,
      'error':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'jobId': jobId,
      'jobType': jobType,
      'provisioningState': provisioningState,
      'reportedProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ProvisionOsReportedPropertiesResponse,
            Map<String, dynamic>
          >(reportedProperties, (value) => value.toMap()),
      'startTimeUtc': startTimeUtc,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentMode: pulumi.decodeOptionalInput(
        map['deploymentMode'],
        pulumi.decodeString,
      ),
      downloadRequest: pulumi.decodeObjectInput(
        map['downloadRequest'],
        DownloadRequestResponse.fromMap,
      ),
      endTimeUtc: pulumi.decodeInput(map['endTimeUtc'], pulumi.decodeString),
      error: pulumi.decodeObjectInput(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      jobId: pulumi.decodeInput(map['jobId'], pulumi.decodeString),
      jobType: pulumi.decodeInput(map['jobType'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      reportedProperties: pulumi.decodeOptionalObjectInput(
        map['reportedProperties'],
        ProvisionOsReportedPropertiesResponse.fromMap,
      ),
      startTimeUtc: pulumi.decodeInput(
        map['startTimeUtc'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
