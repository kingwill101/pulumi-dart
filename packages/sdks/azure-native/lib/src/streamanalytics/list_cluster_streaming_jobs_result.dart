// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_job_response.dart';

/// Result data returned by listClusterStreamingJobs.
class const ListClusterStreamingJobsResult({
  /// The URL to fetch the next set of streaming jobs.
  final String? nextLink,

  /// A list of streaming jobs.
  final List<ClusterJobResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ClusterJobResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(value, ClusterJobResponse.fromMap),
      ),
    );
  }
}
