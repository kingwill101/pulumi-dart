import 'package:pulumi/pulumi.dart' as pulumi;

import 'batch_pipeline_component_deployment_configuration.dart';
import 'batch_retry_settings.dart';
import 'code_configuration.dart';
import 'data_path_asset_reference.dart';
import 'deployment_resource_configuration.dart';
import 'id_asset_reference.dart';
import 'output_path_asset_reference.dart';

/// Batch inference settings per deployment.
class BatchDeploymentProperties {
  /// Code configuration for the endpoint deployment.
  final pulumi.Input<CodeConfiguration?>? codeConfiguration;

  /// Compute target for batch inference operation.
  final pulumi.Input<String?>? compute;

  /// Properties relevant to different deployment types.
  final pulumi.Input<BatchPipelineComponentDeploymentConfiguration?>?
  deploymentConfiguration;

  /// Description of the endpoint deployment.
  final pulumi.Input<String?>? description;

  /// ARM resource ID or AssetId of the environment specification for the endpoint deployment.
  final pulumi.Input<String?>? environmentId;

  /// Environment variables configuration for the deployment.
  final pulumi.Input<Map<String, String>?>? environmentVariables;

  /// Error threshold, if the error count for the entire input goes above this value,
  /// the batch inference will be aborted. Range is [-1, int.MaxValue].
  /// For FileDataset, this value is the count of file failures.
  /// For TabularDataset, this value is the count of record failures.
  /// If set to -1 (the lower bound), all failures during batch inference will be ignored.
  final pulumi.Input<int?>? errorThreshold;

  /// Log verbosity for batch inferencing.
  /// Increasing verbosity order for logging is : Warning, Info and Debug.
  /// The default value is Info.
  final pulumi.Input<dynamic>? loggingLevel;

  /// Indicates maximum number of parallelism per instance.
  final pulumi.Input<int?>? maxConcurrencyPerInstance;

  /// Size of the mini-batch passed to each batch invocation.
  /// For FileDataset, this is the number of files per mini-batch.
  /// For TabularDataset, this is the size of the records in bytes, per mini-batch.
  final pulumi.Input<double?>? miniBatchSize;

  /// Reference to the model asset for the endpoint deployment.
  final pulumi.Input<dynamic>? model;

  /// Enum to determine how batch inferencing will handle output
  final pulumi.Input<dynamic>? outputAction;

  /// Customized output file name for append_row output action.
  final pulumi.Input<String?>? outputFileName;

  /// Property dictionary. Properties can be added, but not removed or altered.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Indicates compute configuration for the job.
  /// If not provided, will default to the defaults defined in ResourceConfiguration.
  final pulumi.Input<DeploymentResourceConfiguration?>? resources;

  /// Retry Settings for the batch inference operation.
  /// If not provided, will default to the defaults defined in BatchRetrySettings.
  final pulumi.Input<BatchRetrySettings?>? retrySettings;

  /// Creates a new [BatchDeploymentProperties].
  /// [codeConfiguration] Code configuration for the endpoint deployment.
  /// [compute] Compute target for batch inference operation.
  /// [deploymentConfiguration] Properties relevant to different deployment types.
  /// [description] Description of the endpoint deployment.
  /// [environmentId] ARM resource ID or AssetId of the environment specification for the endpoint deployment.
  /// [environmentVariables] Environment variables configuration for the deployment.
  /// [errorThreshold] Error threshold, if the error count for the entire input goes above this value,
  /// [loggingLevel] Log verbosity for batch inferencing.
  /// [maxConcurrencyPerInstance] Indicates maximum number of parallelism per instance.
  /// [miniBatchSize] Size of the mini-batch passed to each batch invocation.
  /// [model] Reference to the model asset for the endpoint deployment.
  /// [outputAction] Enum to determine how batch inferencing will handle output
  /// [outputFileName] Customized output file name for append_row output action.
  /// [properties] Property dictionary. Properties can be added, but not removed or altered.
  /// [resources] Indicates compute configuration for the job.
  /// [retrySettings] Retry Settings for the batch inference operation.
  new({
    this.codeConfiguration,
    this.compute,
    this.deploymentConfiguration,
    this.description,
    this.environmentId,
    this.environmentVariables,
    pulumi.Input<int?>? errorThreshold,
    pulumi.Input<dynamic>? loggingLevel,
    pulumi.Input<int?>? maxConcurrencyPerInstance,
    pulumi.Input<double?>? miniBatchSize,
    this.model,
    pulumi.Input<dynamic>? outputAction,
    pulumi.Input<String?>? outputFileName,
    this.properties,
    this.resources,
    this.retrySettings,
  }) : errorThreshold = errorThreshold ?? pulumi.Input.fromValue(-1),
       loggingLevel = loggingLevel ?? pulumi.Input.fromValue('Info'),
       maxConcurrencyPerInstance =
           maxConcurrencyPerInstance ?? pulumi.Input.fromValue(1),
       miniBatchSize = miniBatchSize ?? pulumi.Input.fromValue(10),
       outputAction = outputAction ?? pulumi.Input.fromValue('AppendRow'),
       outputFileName =
           outputFileName ?? pulumi.Input.fromValue('predictions.csv');

  /// Typed view of [model].
  pulumi.Output<BatchDeploymentPropertiesModelUnion?>? get modelValue =>
      switch (model) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<BatchDeploymentPropertiesModelUnion?>(
            input,
            (value) => value == null
                ? null
                : BatchDeploymentPropertiesModelUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CodeConfiguration,
            Map<String, dynamic>
          >(codeConfiguration, (value) => value.toMap()),
      'compute': ?compute,
      'deploymentConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BatchPipelineComponentDeploymentConfiguration,
            Map<String, dynamic>
          >(deploymentConfiguration, (value) => value.toMap()),
      'description': ?description,
      'environmentId': ?environmentId,
      'environmentVariables': ?environmentVariables,
      'errorThreshold': ?errorThreshold,
      'loggingLevel': ?loggingLevel,
      'maxConcurrencyPerInstance': ?maxConcurrencyPerInstance,
      'miniBatchSize': ?miniBatchSize,
      'model': ?model,
      'outputAction': ?outputAction,
      'outputFileName': ?outputFileName,
      'properties': ?properties,
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentResourceConfiguration,
            Map<String, dynamic>
          >(resources, (value) => value.toMap()),
      'retrySettings':
          ?pulumi.Input.mapOptionalInputValue<
            BatchRetrySettings,
            Map<String, dynamic>
          >(retrySettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeConfiguration: pulumi.decodeOptionalObjectInput(
        map['codeConfiguration'],
        CodeConfiguration.fromMap,
      ),
      compute: pulumi.decodeOptionalInput(map['compute'], pulumi.decodeString),
      deploymentConfiguration: pulumi.decodeOptionalObjectInput(
        map['deploymentConfiguration'],
        BatchPipelineComponentDeploymentConfiguration.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      errorThreshold: pulumi.decodeOptionalInput(
        map['errorThreshold'],
        pulumi.decodeInt,
      ),
      loggingLevel: pulumi.decodeOptionalInput(
        map['loggingLevel'],
        (value) => value,
      ),
      maxConcurrencyPerInstance: pulumi.decodeOptionalInput(
        map['maxConcurrencyPerInstance'],
        pulumi.decodeInt,
      ),
      miniBatchSize: pulumi.decodeOptionalInput(
        map['miniBatchSize'],
        pulumi.decodeNumber,
      ),
      model: pulumi.decodeOptionalInput(map['model'], (value) => value),
      outputAction: pulumi.decodeOptionalInput(
        map['outputAction'],
        (value) => value,
      ),
      outputFileName: pulumi.decodeOptionalInput(
        map['outputFileName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        DeploymentResourceConfiguration.fromMap,
      ),
      retrySettings: pulumi.decodeOptionalObjectInput(
        map['retrySettings'],
        BatchRetrySettings.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'referenceType' wire property.
sealed class BatchDeploymentPropertiesModelUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    BatchDeploymentPropertiesModelUnion item => item,
    DataPathAssetReference item =>
      BatchDeploymentPropertiesModelUnionAsDataPathAssetReference(item),
    IdAssetReference item =>
      BatchDeploymentPropertiesModelUnionAsIdAssetReference(item),
    OutputPathAssetReference item =>
      BatchDeploymentPropertiesModelUnionAsOutputPathAssetReference(item),
    Map map => pulumi.decodeObject(
      map,
      BatchDeploymentPropertiesModelUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid BatchDeploymentPropertiesModelUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['referenceType']) {
    'DataPath' => BatchDeploymentPropertiesModelUnionAsDataPathAssetReference(
      DataPathAssetReference.fromMap(map),
    ),
    'Id' => BatchDeploymentPropertiesModelUnionAsIdAssetReference(
      IdAssetReference.fromMap(map),
    ),
    'OutputPath' =>
      BatchDeploymentPropertiesModelUnionAsOutputPathAssetReference(
        OutputPathAssetReference.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown BatchDeploymentPropertiesModelUnion discriminator',
    ),
  };
}

final class const BatchDeploymentPropertiesModelUnionAsDataPathAssetReference(
  final DataPathAssetReference value,
) extends BatchDeploymentPropertiesModelUnion {
  @override
  Map<String, dynamic> toMap() => {
    'referenceType': 'DataPath',
    ...value.toMap(),
  };
}

final class const BatchDeploymentPropertiesModelUnionAsIdAssetReference(
  final IdAssetReference value,
) extends BatchDeploymentPropertiesModelUnion {
  @override
  Map<String, dynamic> toMap() => {'referenceType': 'Id', ...value.toMap()};
}

final class const BatchDeploymentPropertiesModelUnionAsOutputPathAssetReference(
  final OutputPathAssetReference value,
) extends BatchDeploymentPropertiesModelUnion {
  @override
  Map<String, dynamic> toMap() => {
    'referenceType': 'OutputPath',
    ...value.toMap(),
  };
}
