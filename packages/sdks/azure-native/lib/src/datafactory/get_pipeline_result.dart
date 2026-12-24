// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_specification_response.dart';
import 'pipeline_folder_response.dart';
import 'pipeline_policy_response.dart';
import 'system_data_response.dart';
import 'variable_specification_response.dart';

/// Result data returned by getPipeline.
class const GetPipelineResult({
  /// List of activities in pipeline.
  final List<dynamic>? activities,

  /// List of tags that can be used for describing the Pipeline.
  final List<dynamic>? annotations,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The max number of concurrent runs for the pipeline.
  final int? concurrency,

  /// The description of the pipeline.
  final String? description,

  /// "If etag is provided in the response body, it may also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.")
  final String? etag,

  /// The folder that this Pipeline is in. If not specified, Pipeline will appear at the root level.
  final PipelineFolderResponse? folder,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// List of parameters for pipeline.
  final Map<String, ParameterSpecificationResponse>? parameters,

  /// Pipeline Policy.
  final PipelinePolicyResponse? policy,

  /// Dimensions emitted by Pipeline.
  final dynamic runDimensions,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// List of variables for pipeline.
  final Map<String, VariableSpecificationResponse>? variables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activities': ?activities,
      'annotations': ?annotations,
      'azureApiVersion': ?azureApiVersion,
      'concurrency': ?concurrency,
      'description': ?description,
      'etag': ?etag,
      'folder': ?folder?.toMap(),
      'id': ?id,
      'name': ?name,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            ParameterSpecificationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'policy': ?policy?.toMap(),
      'runDimensions': ?runDimensions,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'variables': ?switch (variables) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            VariableSpecificationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activities: pulumi.decodeOptional(
        map['activities'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      concurrency: pulumi.decodeOptional(map['concurrency'], pulumi.decodeInt),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      folder: pulumi.decodeNullableObject(
        map['folder'],
        PipelineFolderResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
      policy: pulumi.decodeNullableObject(
        map['policy'],
        PipelinePolicyResponse.fromMap,
      ),
      runDimensions: pulumi.decodeOptional(
        map['runDimensions'],
        (value) => value,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      variables: pulumi.decodeOptional(
        map['variables'],
        (value) => pulumi.decodeObjectMap(
          value,
          VariableSpecificationResponse.fromMap,
        ),
      ),
    );
  }
}
