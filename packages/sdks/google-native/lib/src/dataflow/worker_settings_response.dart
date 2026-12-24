// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Provides data to pass through to the worker harness.
class const WorkerSettingsResponse({
  /// The base URL for accessing Google Cloud APIs. When workers access Google Cloud APIs, they logically do so via relative URLs. If this field is specified, it supplies the base URL to use for resolving these relative URLs. The normative algorithm used is defined by RFC 1808, "Relative Uniform Resource Locators". If not specified, the default value is "http://www.googleapis.com/"
  required final pulumi.Input<String> baseUrl,

  /// Whether to send work progress updates to the service.
  required final pulumi.Input<bool> reportingEnabled,

  /// The Cloud Dataflow service path relative to the root URL, for example, "dataflow/v1b3/projects".
  required final pulumi.Input<String> servicePath,

  /// The Shuffle service path relative to the root URL, for example, "shuffle/v1beta1".
  required final pulumi.Input<String> shuffleServicePath,

  /// The prefix of the resources the system should use for temporary storage. The supported resource type is: Google Cloud Storage: storage.googleapis.com/{bucket}/{object} bucket.storage.googleapis.com/{object}
  required final pulumi.Input<String> tempStoragePrefix,

  /// The ID of the worker running this pipeline.
  required final pulumi.Input<String> workerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseUrl': baseUrl,
      'reportingEnabled': reportingEnabled,
      'servicePath': servicePath,
      'shuffleServicePath': shuffleServicePath,
      'tempStoragePrefix': tempStoragePrefix,
      'workerId': workerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseUrl: pulumi.decodeInput(map['baseUrl'], pulumi.decodeString),
      reportingEnabled: pulumi.decodeInput(
        map['reportingEnabled'],
        pulumi.decodeBool,
      ),
      servicePath: pulumi.decodeInput(map['servicePath'], pulumi.decodeString),
      shuffleServicePath: pulumi.decodeInput(
        map['shuffleServicePath'],
        pulumi.decodeString,
      ),
      tempStoragePrefix: pulumi.decodeInput(
        map['tempStoragePrefix'],
        pulumi.decodeString,
      ),
      workerId: pulumi.decodeInput(map['workerId'], pulumi.decodeString),
    );
  }
}
