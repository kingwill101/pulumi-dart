// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_run_request_response.dart';
import 'pipeline_run_response_response.dart';
import 'system_data_response.dart';

/// Result data returned by getPipelineRun.
class const GetPipelineRunResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// How the pipeline run should be forced to recreate even if the pipeline run configuration has not changed.
  final String? forceUpdateTag,

  /// The resource ID.
  final String? id,

  /// The name of the resource.
  final String? name,

  /// The provisioning state of a pipeline run.
  final String? provisioningState,

  /// The request parameters for a pipeline run.
  final PipelineRunRequestResponse? request,

  /// The response of a pipeline run.
  final PipelineRunResponseResponse? response,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'forceUpdateTag': ?forceUpdateTag,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'request': ?request?.toMap(),
      'response': ?response?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      forceUpdateTag: pulumi.decodeOptional(
        map['forceUpdateTag'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      request: pulumi.decodeNullableObject(
        map['request'],
        PipelineRunRequestResponse.fromMap,
      ),
      response: pulumi.decodeNullableObject(
        map['response'],
        PipelineRunResponseResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
