// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_properties.dart';
import 'import_pipeline_source_properties.dart';
import 'pipeline_trigger_properties.dart';

/// {@template pulumi_containerregistry_import_pipeline_args_doc}
/// The set of arguments for ImportPipeline.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_import_pipeline_args_doc}
class const ImportPipelineArgs({
  /// The identity of the import pipeline.
  final pulumi.Input<IdentityProperties?>? identity,

  /// The name of the import pipeline.
  final pulumi.Input<String?>? importPipelineName,

  /// The location of the import pipeline.
  final pulumi.Input<String?>? location,

  /// The list of all options configured for the pipeline.
  final pulumi.Input<List<dynamic>?>? options,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The source properties of the import pipeline.
  required final pulumi.Input<ImportPipelineSourceProperties> source,

  /// The properties that describe the trigger of the import pipeline.
  final pulumi.Input<PipelineTriggerProperties?>? trigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityProperties,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'importPipelineName': ?importPipelineName,
      'location': ?location,
      'options': ?options,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'source':
          pulumi.Input.mapInputValue<
            ImportPipelineSourceProperties,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'trigger':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineTriggerProperties,
            Map<String, dynamic>
          >(trigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        IdentityProperties.fromMap,
      ),
      importPipelineName: pulumi.decodeOptionalInput(
        map['importPipelineName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      options: pulumi.decodeOptionalInput(
        map['options'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeObjectInput(
        map['source'],
        ImportPipelineSourceProperties.fromMap,
      ),
      trigger: pulumi.decodeOptionalObjectInput(
        map['trigger'],
        PipelineTriggerProperties.fromMap,
      ),
    );
  }
}
