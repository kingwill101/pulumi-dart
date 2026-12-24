// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_run_source_properties_response.dart';
import 'pipeline_run_target_properties_response.dart';

/// The request properties provided for a pipeline run.
class const PipelineRunRequestResponse({
  /// List of source artifacts to be transferred by the pipeline.
  /// Specify an image by repository ('hello-world'). This will use the 'latest' tag.
  /// Specify an image by tag ('hello-world:latest').
  /// Specify an image by sha256-based manifest digest ('hello-world@sha256:abc123').
  final pulumi.Input<List<String>?>? artifacts,

  /// The digest of the tar used to transfer the artifacts.
  final pulumi.Input<String?>? catalogDigest,

  /// The resource ID of the pipeline to run.
  final pulumi.Input<String?>? pipelineResourceId,

  /// The source properties of the pipeline run.
  final pulumi.Input<PipelineRunSourcePropertiesResponse?>? source,

  /// The target properties of the pipeline run.
  final pulumi.Input<PipelineRunTargetPropertiesResponse?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifacts': ?artifacts,
      'catalogDigest': ?catalogDigest,
      'pipelineResourceId': ?pipelineResourceId,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineRunSourcePropertiesResponse,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineRunTargetPropertiesResponse,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifacts: pulumi.decodeOptionalInput(
        map['artifacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      catalogDigest: pulumi.decodeOptionalInput(
        map['catalogDigest'],
        pulumi.decodeString,
      ),
      pipelineResourceId: pulumi.decodeOptionalInput(
        map['pipelineResourceId'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        PipelineRunSourcePropertiesResponse.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        PipelineRunTargetPropertiesResponse.fromMap,
      ),
    );
  }
}
