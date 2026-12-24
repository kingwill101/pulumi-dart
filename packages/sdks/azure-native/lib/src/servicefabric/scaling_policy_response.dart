import 'package:pulumi/pulumi.dart' as pulumi;

import 'add_remove_incremental_named_partition_scaling_mechanism_response.dart';
import 'average_partition_load_scaling_trigger_response.dart';
import 'average_service_load_scaling_trigger_response.dart';
import 'partition_instance_count_scale_mechanism_response.dart';

/// Specifies a metric to load balance a service during runtime.
class const ScalingPolicyResponse({
  /// Specifies the mechanism associated with this scaling policy
  required final pulumi.Input<dynamic> scalingMechanism,

  /// Specifies the trigger associated with this scaling policy.
  required final pulumi.Input<dynamic> scalingTrigger,
}) {
  /// Typed view of [scalingMechanism].
  pulumi.Output<ScalingPolicyResponseScalingMechanismUnion>
  get scalingMechanismValue =>
      pulumi.decodeUnionInput<ScalingPolicyResponseScalingMechanismUnion>(
        scalingMechanism,
        ScalingPolicyResponseScalingMechanismUnion.fromValue,
      );

  /// Typed view of [scalingTrigger].
  pulumi.Output<ScalingPolicyResponseScalingTriggerUnion>
  get scalingTriggerValue =>
      pulumi.decodeUnionInput<ScalingPolicyResponseScalingTriggerUnion>(
        scalingTrigger,
        ScalingPolicyResponseScalingTriggerUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scalingMechanism': scalingMechanism,
      'scalingTrigger': scalingTrigger,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scalingMechanism: pulumi.decodeInput(
        map['scalingMechanism'],
        (value) => value,
      ),
      scalingTrigger: pulumi.decodeInput(
        map['scalingTrigger'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'kind' wire property.
sealed class ScalingPolicyResponseScalingMechanismUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ScalingPolicyResponseScalingMechanismUnion item => item,
    AddRemoveIncrementalNamedPartitionScalingMechanismResponse item =>
      ScalingPolicyResponseScalingMechanismUnionAsAddRemoveIncrementalNamedPartitionScalingMechanismResponse(
        item,
      ),
    PartitionInstanceCountScaleMechanismResponse item =>
      ScalingPolicyResponseScalingMechanismUnionAsPartitionInstanceCountScaleMechanismResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ScalingPolicyResponseScalingMechanismUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ScalingPolicyResponseScalingMechanismUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'AddRemoveIncrementalNamedPartition' =>
      ScalingPolicyResponseScalingMechanismUnionAsAddRemoveIncrementalNamedPartitionScalingMechanismResponse(
        AddRemoveIncrementalNamedPartitionScalingMechanismResponse.fromMap(map),
      ),
    'ScalePartitionInstanceCount' =>
      ScalingPolicyResponseScalingMechanismUnionAsPartitionInstanceCountScaleMechanismResponse(
        PartitionInstanceCountScaleMechanismResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ScalingPolicyResponseScalingMechanismUnion discriminator',
    ),
  };
}

final class const ScalingPolicyResponseScalingMechanismUnionAsAddRemoveIncrementalNamedPartitionScalingMechanismResponse(
  final AddRemoveIncrementalNamedPartitionScalingMechanismResponse value,
) extends ScalingPolicyResponseScalingMechanismUnion {
  @override
  Map<String, dynamic> toMap() => {
    'kind': 'AddRemoveIncrementalNamedPartition',
    ...value.toMap(),
  };
}

final class const ScalingPolicyResponseScalingMechanismUnionAsPartitionInstanceCountScaleMechanismResponse(
  final PartitionInstanceCountScaleMechanismResponse value,
) extends ScalingPolicyResponseScalingMechanismUnion {
  @override
  Map<String, dynamic> toMap() => {
    'kind': 'ScalePartitionInstanceCount',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'kind' wire property.
sealed class ScalingPolicyResponseScalingTriggerUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ScalingPolicyResponseScalingTriggerUnion item => item,
    AveragePartitionLoadScalingTriggerResponse item =>
      ScalingPolicyResponseScalingTriggerUnionAsAveragePartitionLoadScalingTriggerResponse(
        item,
      ),
    AverageServiceLoadScalingTriggerResponse item =>
      ScalingPolicyResponseScalingTriggerUnionAsAverageServiceLoadScalingTriggerResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ScalingPolicyResponseScalingTriggerUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ScalingPolicyResponseScalingTriggerUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'AveragePartitionLoadTrigger' =>
      ScalingPolicyResponseScalingTriggerUnionAsAveragePartitionLoadScalingTriggerResponse(
        AveragePartitionLoadScalingTriggerResponse.fromMap(map),
      ),
    'AverageServiceLoadTrigger' =>
      ScalingPolicyResponseScalingTriggerUnionAsAverageServiceLoadScalingTriggerResponse(
        AverageServiceLoadScalingTriggerResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ScalingPolicyResponseScalingTriggerUnion discriminator',
    ),
  };
}

final class const ScalingPolicyResponseScalingTriggerUnionAsAveragePartitionLoadScalingTriggerResponse(
  final AveragePartitionLoadScalingTriggerResponse value,
) extends ScalingPolicyResponseScalingTriggerUnion {
  @override
  Map<String, dynamic> toMap() => {
    'kind': 'AveragePartitionLoadTrigger',
    ...value.toMap(),
  };
}

final class const ScalingPolicyResponseScalingTriggerUnionAsAverageServiceLoadScalingTriggerResponse(
  final AverageServiceLoadScalingTriggerResponse value,
) extends ScalingPolicyResponseScalingTriggerUnion {
  @override
  Map<String, dynamic> toMap() => {
    'kind': 'AverageServiceLoadTrigger',
    ...value.toMap(),
  };
}
