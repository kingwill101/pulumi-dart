// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'execution_spec_response.dart';
import 'object_meta_response.dart';

/// ExecutionTemplateSpec describes the metadata and spec an Execution should have when created from a job.
class const ExecutionTemplateSpecResponse({
  /// Optional. Optional metadata for this Execution, including labels and annotations. The following annotation keys set properties of the created execution: * `run.googleapis.com/cloudsql-instances` sets Cloud SQL connections. Multiple values should be comma separated. * `run.googleapis.com/vpc-access-connector` sets a Serverless VPC Access connector. * `run.googleapis.com/vpc-access-egress` sets VPC egress. Supported values are `all-traffic`, `all` (deprecated), and `private-ranges-only`. `all-traffic` and `all` provide the same functionality. `all` is deprecated but will continue to be supported. Prefer `all-traffic`.
  required final pulumi.Input<ObjectMetaResponse> metadata,

  /// ExecutionSpec holds the desired configuration for executions of this job.
  required final pulumi.Input<ExecutionSpecResponse> spec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadata':
          pulumi.Input.mapInputValue<ObjectMetaResponse, Map<String, dynamic>>(
            metadata,
            (value) => value.toMap(),
          ),
      'spec':
          pulumi.Input.mapInputValue<
            ExecutionSpecResponse,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        ObjectMetaResponse.fromMap,
      ),
      spec: pulumi.decodeObjectInput(
        map['spec'],
        ExecutionSpecResponse.fromMap,
      ),
    );
  }
}
