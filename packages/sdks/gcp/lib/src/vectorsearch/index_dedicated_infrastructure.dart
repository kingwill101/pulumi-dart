// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'index_dedicated_infrastructure_autoscaling_spec.dart';

class const IndexDedicatedInfrastructure({
  /// Autoscaling specification.
  /// Structure is documented below.
  final pulumi.Input<IndexDedicatedInfrastructureAutoscalingSpec?>?
  autoscalingSpec,

  /// Mode of the dedicated infrastructure. Defaults to `PERFORMANCE_OPTIMIZED`.
  /// Possible values are: `MODE_UNSPECIFIED`, `STORAGE_OPTIMIZED`, `PERFORMANCE_OPTIMIZED`.
  final pulumi.Input<String?>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingSpec':
          ?pulumi.Input.mapOptionalInputValue<
            IndexDedicatedInfrastructureAutoscalingSpec,
            Map<String, dynamic>
          >(autoscalingSpec, (value) => value.toMap()),
      'mode': ?mode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingSpec: pulumi.decodeOptionalObjectInput(
        map['autoscalingSpec'],
        IndexDedicatedInfrastructureAutoscalingSpec.fromMap,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
    );
  }
}
