// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// CloudRunMetadata contains information from a Cloud Run deployment.
class const CloudRunMetadataResponse({
  /// The name of the Cloud Run job that is associated with a `Rollout`. Format is `projects/{project}/locations/{location}/jobs/{job_name}`.
  required final pulumi.Input<String> job,

  /// The Cloud Run Revision id associated with a `Rollout`.
  required final pulumi.Input<String> revision,

  /// The name of the Cloud Run Service that is associated with a `Rollout`. Format is `projects/{project}/locations/{location}/services/{service}`.
  required final pulumi.Input<String> service,

  /// The Cloud Run Service urls that are associated with a `Rollout`.
  required final pulumi.Input<List<String>> serviceUrls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'job': job,
      'revision': revision,
      'service': service,
      'serviceUrls': serviceUrls,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      job: pulumi.decodeInput(map['job'], pulumi.decodeString),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
      serviceUrls: pulumi.decodeInput(
        map['serviceUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
