// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_spec_response.dart';
import 'job_status_response.dart';
import 'object_meta_response.dart';

/// Result data returned by getJob.
class const GetJobResult({
  /// Optional. APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values.
  final String? apiVersion,

  /// Optional. Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase.
  final String? kind,

  /// Optional. Standard object's metadata.
  final ObjectMetaResponse? metadata,

  /// Optional. Specification of the desired behavior of a job.
  final JobSpecResponse? spec,

  /// Current status of a job.
  final JobStatusResponse? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': ?apiVersion,
      'kind': ?kind,
      'metadata': ?metadata?.toMap(),
      'spec': ?spec?.toMap(),
      'status': ?status?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeOptional(map['apiVersion'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        ObjectMetaResponse.fromMap,
      ),
      spec: pulumi.decodeNullableObject(map['spec'], JobSpecResponse.fromMap),
      status: pulumi.decodeNullableObject(
        map['status'],
        JobStatusResponse.fromMap,
      ),
    );
  }
}
