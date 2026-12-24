// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'pipeline_input.dart';
import 'pipeline_stage.dart';

/// {@template pulumi_iotoperationsdataprocessor_pipeline_args_doc}
/// The set of arguments for Pipeline.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsdataprocessor_pipeline_args_doc}
class const PipelineArgs({
  /// Detailed description of the Pipeline.
  final pulumi.Input<String?>? description,

  /// Flag indicating whether the pipeline should be running or not.
  required final pulumi.Input<bool> enabled,

  /// Edge location of the resource.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// Information about where to pull input data from.
  required final pulumi.Input<PipelineInput> input,

  /// Name of instance.
  required final pulumi.Input<String> instanceName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of pipeline
  final pulumi.Input<String?>? pipelineName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Map of stage ids to stage configurations for all pipeline processing and output stages.
  required final pulumi.Input<Map<String, PipelineStage>> stages,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'enabled': enabled,
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'input': pulumi.Input.mapInputValue<PipelineInput, Map<String, dynamic>>(
        input,
        (value) => value.toMap(),
      ),
      'instanceName': instanceName,
      'location': ?location,
      'pipelineName': ?pipelineName,
      'resourceGroupName': resourceGroupName,
      'stages':
          pulumi.Input.mapInputValue<
            Map<String, PipelineStage>,
            Map<String, Map<String, dynamic>>
          >(
            stages,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PipelineStage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      input: pulumi.decodeObjectInput(map['input'], PipelineInput.fromMap),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      pipelineName: pulumi.decodeOptionalInput(
        map['pipelineName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      stages: pulumi.decodeInput(
        map['stages'],
        (value) => pulumi.decodeObjectMap(value, PipelineStage.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
