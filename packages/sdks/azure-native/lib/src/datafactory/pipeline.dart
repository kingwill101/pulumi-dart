import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_specification_response.dart';
import 'pipeline_args.dart';
import 'pipeline_folder_response.dart';
import 'pipeline_policy_response.dart';
import 'system_data_response.dart';
import 'variable_specification_response.dart';

/// Pipeline resource type.
///
/// Uses Azure REST API version 2018-06-01. In version 2.x of the Azure Native provider, it used API version 2018-06-01.
class Pipeline extends pulumi.CustomResource {
  /// List of activities in pipeline.
  late final pulumi.Output<List<dynamic>?> activities;

  /// List of tags that can be used for describing the Pipeline.
  late final pulumi.Output<List<dynamic>?> annotations;

  /// The Azure API version of the resource.
  late final pulumi.Output<String> azureApiVersion;

  /// The max number of concurrent runs for the pipeline.
  late final pulumi.Output<int?> concurrency;

  /// The description of the pipeline.
  late final pulumi.Output<String?> description;

  /// "If etag is provided in the response body, it may also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.")
  late final pulumi.Output<String> etag;

  /// The folder that this Pipeline is in. If not specified, Pipeline will appear at the root level.
  late final pulumi.Output<PipelineFolderResponse?> folder;

  /// The name of the resource
  late final pulumi.Output<String> name;

  /// List of parameters for pipeline.
  late final pulumi.Output<Map<String, ParameterSpecificationResponse>?>
  parameters;

  /// Pipeline Policy.
  late final pulumi.Output<PipelinePolicyResponse?> policy;

  /// Dimensions emitted by Pipeline.
  late final pulumi.Output<dynamic> runDimensions;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  late final pulumi.Output<SystemDataResponse> systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  late final pulumi.Output<String> type;

  /// List of variables for pipeline.
  late final pulumi.Output<Map<String, VariableSpecificationResponse>?>
  variables;

  /// Creates a new [Pipeline].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Pipeline]. {@macro pulumi_datafactory_pipeline_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Pipeline(
    String name, {
    PipelineArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'azure-native:datafactory:Pipeline',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    activities = registerOutput<List<dynamic>?>(
      'activities',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
    annotations = registerOutput<List<dynamic>?>(
      'annotations',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
    azureApiVersion = registerOutput<String>('azureApiVersion');
    concurrency = registerOutput<int?>('concurrency');
    description = registerOutput<String?>('description');
    etag = registerOutput<String>('etag');
    folder = registerOutput<PipelineFolderResponse?>(
      'folder',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, PipelineFolderResponse.fromMap),
    );
    this.name = registerOutput<String>('name');
    parameters = registerOutput<Map<String, ParameterSpecificationResponse>?>(
      'parameters',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
    );
    policy = registerOutput<PipelinePolicyResponse?>(
      'policy',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, PipelinePolicyResponse.fromMap),
    );
    runDimensions = registerOutput<dynamic>('runDimensions');
    systemData = registerOutput<SystemDataResponse>(
      'systemData',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, SystemDataResponse.fromMap),
    );
    type = registerOutput<String>('type');
    variables = registerOutput<Map<String, VariableSpecificationResponse>?>(
      'variables',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectMap(
          value,
          VariableSpecificationResponse.fromMap,
        ),
      ),
    );
  }

  /// Creates a typed reference to an existing [Pipeline] resource.
  Pipeline.reference(String urn)
    : super(
        'azure-native:datafactory:Pipeline',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    activities = registerOutput<List<dynamic>?>(
      'activities',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
    annotations = registerOutput<List<dynamic>?>(
      'annotations',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
    azureApiVersion = registerOutput<String>('azureApiVersion');
    concurrency = registerOutput<int?>('concurrency');
    description = registerOutput<String?>('description');
    etag = registerOutput<String>('etag');
    folder = registerOutput<PipelineFolderResponse?>(
      'folder',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, PipelineFolderResponse.fromMap),
    );
    name = registerOutput<String>('name');
    parameters = registerOutput<Map<String, ParameterSpecificationResponse>?>(
      'parameters',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
    );
    policy = registerOutput<PipelinePolicyResponse?>(
      'policy',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, PipelinePolicyResponse.fromMap),
    );
    runDimensions = registerOutput<dynamic>('runDimensions');
    systemData = registerOutput<SystemDataResponse>(
      'systemData',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, SystemDataResponse.fromMap),
    );
    type = registerOutput<String>('type');
    variables = registerOutput<Map<String, VariableSpecificationResponse>?>(
      'variables',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectMap(
          value,
          VariableSpecificationResponse.fromMap,
        ),
      ),
    );
  }
}
