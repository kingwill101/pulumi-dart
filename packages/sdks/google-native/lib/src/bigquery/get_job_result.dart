// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_configuration_response.dart';
import 'job_reference_response.dart';
import 'job_statistics_response.dart';
import 'job_status_response.dart';

/// Result data returned by getJob.
class const GetJobResult({
  /// [Required] Describes the job configuration.
  final JobConfigurationResponse? configuration,

  /// A hash of this resource.
  final String? etag,

  /// If set, it provides the reason why a Job was created. If not set, it should be treated as the default: REQUESTED. This feature is not yet available. Jobs will always be created.
  final dynamic jobCreationReason,

  /// [Optional] Reference describing the unique-per-user name of the job.
  final JobReferenceResponse? jobReference,

  /// The type of the resource.
  final String? kind,

  /// A URL that can be used to access this resource again.
  final String? selfLink,

  /// Information about the job, including starting time and ending time of the job.
  final JobStatisticsResponse? statistics,

  /// The status of this job. Examine this value when polling an asynchronous job to see if the job is complete.
  final JobStatusResponse? status,

  /// Email address of the user who ran the job.
  final String? userEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration': ?configuration?.toMap(),
      'etag': ?etag,
      'jobCreationReason': ?jobCreationReason,
      'jobReference': ?jobReference?.toMap(),
      'kind': ?kind,
      'selfLink': ?selfLink,
      'statistics': ?statistics?.toMap(),
      'status': ?status?.toMap(),
      'userEmail': ?userEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeNullableObject(
        map['configuration'],
        JobConfigurationResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      jobCreationReason: pulumi.decodeOptional(
        map['jobCreationReason'],
        (value) => value,
      ),
      jobReference: pulumi.decodeNullableObject(
        map['jobReference'],
        JobReferenceResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      statistics: pulumi.decodeNullableObject(
        map['statistics'],
        JobStatisticsResponse.fromMap,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        JobStatusResponse.fromMap,
      ),
      userEmail: pulumi.decodeOptional(map['userEmail'], pulumi.decodeString),
    );
  }
}
