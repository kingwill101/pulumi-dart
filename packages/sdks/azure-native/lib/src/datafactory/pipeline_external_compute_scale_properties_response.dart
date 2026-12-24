// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PipelineExternalComputeScale properties for managed integration runtime.
class const PipelineExternalComputeScalePropertiesResponse({
  /// Number of the the external nodes, which should be greater than 0 and less than 11.
  final pulumi.Input<int?>? numberOfExternalNodes,

  /// Number of the pipeline nodes, which should be greater than 0 and less than 11.
  final pulumi.Input<int?>? numberOfPipelineNodes,

  /// Time to live (in minutes) setting of integration runtime which will execute pipeline and external activity.
  final pulumi.Input<int?>? timeToLive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'numberOfExternalNodes': ?numberOfExternalNodes,
      'numberOfPipelineNodes': ?numberOfPipelineNodes,
      'timeToLive': ?timeToLive,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      numberOfExternalNodes: pulumi.decodeOptionalInput(
        map['numberOfExternalNodes'],
        pulumi.decodeInt,
      ),
      numberOfPipelineNodes: pulumi.decodeOptionalInput(
        map['numberOfPipelineNodes'],
        pulumi.decodeInt,
      ),
      timeToLive: pulumi.decodeOptionalInput(
        map['timeToLive'],
        pulumi.decodeInt,
      ),
    );
  }
}
