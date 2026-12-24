// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datafactory_pipeline_pipeline_args_doc}
/// The set of arguments for Pipeline.
/// {@endtemplate}
/// {@macro pulumi_datafactory_pipeline_pipeline_args_doc}
class const PipelineArgs({
  /// A JSON object that contains the activities that will be associated with the Data Factory Pipeline.
  final pulumi.Input<String?>? activitiesJson,

  /// List of tags that can be used for describing the Data Factory Pipeline.
  final pulumi.Input<List<String>?>? annotations,

  /// The max number of concurrent runs for the Data Factory Pipeline. Must be between `1` and `50`.
  final pulumi.Input<int?>? concurrency,

  /// The Data Factory ID in which to associate the Linked Service with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Pipeline.
  final pulumi.Input<String?>? description,

  /// The folder that this Pipeline is in. If not specified, the Pipeline will appear at the root level.
  final pulumi.Input<String?>? folder,

  /// The TimeSpan value after which an Azure Monitoring Metric is fired.
  final pulumi.Input<String?>? moniterMetricsAfterDuration,

  /// Specifies the name of the Data Factory Pipeline. Changing this forces a new resource to be created. Must be globally unique. See the [Microsoft documentation](https://docs.microsoft.com/azure/data-factory/naming-rules) for all restrictions.
  final pulumi.Input<String?>? name,

  /// A map of parameters to associate with the Data Factory Pipeline.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// A map of variables to associate with the Data Factory Pipeline.
  final pulumi.Input<Map<String, String>?>? variables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activitiesJson': ?activitiesJson,
      'annotations': ?annotations,
      'concurrency': ?concurrency,
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'folder': ?folder,
      'moniterMetricsAfterDuration': ?moniterMetricsAfterDuration,
      'name': ?name,
      'parameters': ?parameters,
      'variables': ?variables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activitiesJson: pulumi.decodeOptionalInput(
        map['activitiesJson'],
        pulumi.decodeString,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      concurrency: pulumi.decodeOptionalInput(
        map['concurrency'],
        pulumi.decodeInt,
      ),
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      folder: pulumi.decodeOptionalInput(map['folder'], pulumi.decodeString),
      moniterMetricsAfterDuration: pulumi.decodeOptionalInput(
        map['moniterMetricsAfterDuration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      variables: pulumi.decodeOptionalInput(
        map['variables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
