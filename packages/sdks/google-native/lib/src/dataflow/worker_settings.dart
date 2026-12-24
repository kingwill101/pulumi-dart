// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Provides data to pass through to the worker harness.
class const WorkerSettings({
  /// The base URL for accessing Google Cloud APIs. When workers access Google Cloud APIs, they logically do so via relative URLs. If this field is specified, it supplies the base URL to use for resolving these relative URLs. The normative algorithm used is defined by RFC 1808, "Relative Uniform Resource Locators". If not specified, the default value is "http://www.googleapis.com/"
  final pulumi.Input<String?>? baseUrl,

  /// Whether to send work progress updates to the service.
  final pulumi.Input<bool?>? reportingEnabled,

  /// The Cloud Dataflow service path relative to the root URL, for example, "dataflow/v1b3/projects".
  final pulumi.Input<String?>? servicePath,

  /// The Shuffle service path relative to the root URL, for example, "shuffle/v1beta1".
  final pulumi.Input<String?>? shuffleServicePath,

  /// The prefix of the resources the system should use for temporary storage. The supported resource type is: Google Cloud Storage: storage.googleapis.com/{bucket}/{object} bucket.storage.googleapis.com/{object}
  final pulumi.Input<String?>? tempStoragePrefix,

  /// The ID of the worker running this pipeline.
  final pulumi.Input<String?>? workerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseUrl': ?baseUrl,
      'reportingEnabled': ?reportingEnabled,
      'servicePath': ?servicePath,
      'shuffleServicePath': ?shuffleServicePath,
      'tempStoragePrefix': ?tempStoragePrefix,
      'workerId': ?workerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseUrl: pulumi.decodeOptionalInput(map['baseUrl'], pulumi.decodeString),
      reportingEnabled: pulumi.decodeOptionalInput(
        map['reportingEnabled'],
        pulumi.decodeBool,
      ),
      servicePath: pulumi.decodeOptionalInput(
        map['servicePath'],
        pulumi.decodeString,
      ),
      shuffleServicePath: pulumi.decodeOptionalInput(
        map['shuffleServicePath'],
        pulumi.decodeString,
      ),
      tempStoragePrefix: pulumi.decodeOptionalInput(
        map['tempStoragePrefix'],
        pulumi.decodeString,
      ),
      workerId: pulumi.decodeOptionalInput(
        map['workerId'],
        pulumi.decodeString,
      ),
    );
  }
}
