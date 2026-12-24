// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntegrationRuntimeSsisPipelineExternalComputeScale({
  /// Specifies the number of the external nodes, which should be greater than `0` and less than `11`.
  final pulumi.Input<int?>? numberOfExternalNodes,

  /// Specifies the number of the pipeline nodes, which should be greater than `0` and less than `11`.
  final pulumi.Input<int?>? numberOfPipelineNodes,

  /// Specifies the time to live (in minutes) setting of integration runtime which will execute copy activity. Possible values are at least `5`.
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
