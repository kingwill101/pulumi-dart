import 'package:pulumi/pulumi.dart' as pulumi;

import 'add_remove_incremental_named_partition_scaling_mechanism.dart';
import 'average_partition_load_scaling_trigger.dart';
import 'average_service_load_scaling_trigger.dart';
import 'partition_instance_count_scale_mechanism.dart';

/// Specifies a metric to load balance a service during runtime.
class const ScalingPolicy({
  /// Specifies the mechanism associated with this scaling policy
  required final pulumi.Input<dynamic> scalingMechanism,

  /// Specifies the trigger associated with this scaling policy.
  required final pulumi.Input<dynamic> scalingTrigger,
}) {
  /// Typed view of [scalingMechanism].
  pulumi.Output<ScalingPolicyScalingMechanismUnion> get scalingMechanismValue =>
      pulumi.decodeUnionInput<ScalingPolicyScalingMechanismUnion>(
        scalingMechanism,
        ScalingPolicyScalingMechanismUnion.fromValue,
      );

  /// Typed view of [scalingTrigger].
  pulumi.Output<ScalingPolicyScalingTriggerUnion> get scalingTriggerValue =>
      pulumi.decodeUnionInput<ScalingPolicyScalingTriggerUnion>(
        scalingTrigger,
        ScalingPolicyScalingTriggerUnion.fromValue,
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
sealed class ScalingPolicyScalingMechanismUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ScalingPolicyScalingMechanismUnion item => item,
    AddRemoveIncrementalNamedPartitionScalingMechanism item =>
      ScalingPolicyScalingMechanismUnionAsAddRemoveIncrementalNamedPartitionScalingMechanism(
        item,
      ),
    PartitionInstanceCountScaleMechanism item =>
      ScalingPolicyScalingMechanismUnionAsPartitionInstanceCountScaleMechanism(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ScalingPolicyScalingMechanismUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ScalingPolicyScalingMechanismUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'AddRemoveIncrementalNamedPartition' =>
      ScalingPolicyScalingMechanismUnionAsAddRemoveIncrementalNamedPartitionScalingMechanism(
        AddRemoveIncrementalNamedPartitionScalingMechanism.fromMap(map),
      ),
    'ScalePartitionInstanceCount' =>
      ScalingPolicyScalingMechanismUnionAsPartitionInstanceCountScaleMechanism(
        PartitionInstanceCountScaleMechanism.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ScalingPolicyScalingMechanismUnion discriminator',
    ),
  };
}

final class const ScalingPolicyScalingMechanismUnionAsAddRemoveIncrementalNamedPartitionScalingMechanism(
  final AddRemoveIncrementalNamedPartitionScalingMechanism value,
) extends ScalingPolicyScalingMechanismUnion {
  @override
  Map<String, dynamic> toMap() => {
    'kind': 'AddRemoveIncrementalNamedPartition',
    ...value.toMap(),
  };
}

final class const ScalingPolicyScalingMechanismUnionAsPartitionInstanceCountScaleMechanism(
  final PartitionInstanceCountScaleMechanism value,
) extends ScalingPolicyScalingMechanismUnion {
  @override
  Map<String, dynamic> toMap() => {
    'kind': 'ScalePartitionInstanceCount',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'kind' wire property.
sealed class ScalingPolicyScalingTriggerUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ScalingPolicyScalingTriggerUnion item => item,
    AveragePartitionLoadScalingTrigger item =>
      ScalingPolicyScalingTriggerUnionAsAveragePartitionLoadScalingTrigger(
        item,
      ),
    AverageServiceLoadScalingTrigger item =>
      ScalingPolicyScalingTriggerUnionAsAverageServiceLoadScalingTrigger(item),
    Map map => pulumi.decodeObject(
      map,
      ScalingPolicyScalingTriggerUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ScalingPolicyScalingTriggerUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'AveragePartitionLoadTrigger' =>
      ScalingPolicyScalingTriggerUnionAsAveragePartitionLoadScalingTrigger(
        AveragePartitionLoadScalingTrigger.fromMap(map),
      ),
    'AverageServiceLoadTrigger' =>
      ScalingPolicyScalingTriggerUnionAsAverageServiceLoadScalingTrigger(
        AverageServiceLoadScalingTrigger.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ScalingPolicyScalingTriggerUnion discriminator',
    ),
  };
}

final class const ScalingPolicyScalingTriggerUnionAsAveragePartitionLoadScalingTrigger(
  final AveragePartitionLoadScalingTrigger value,
) extends ScalingPolicyScalingTriggerUnion {
  @override
  Map<String, dynamic> toMap() => {
    'kind': 'AveragePartitionLoadTrigger',
    ...value.toMap(),
  };
}

final class const ScalingPolicyScalingTriggerUnionAsAverageServiceLoadScalingTrigger(
  final AverageServiceLoadScalingTrigger value,
) extends ScalingPolicyScalingTriggerUnion {
  @override
  Map<String, dynamic> toMap() => {
    'kind': 'AverageServiceLoadTrigger',
    ...value.toMap(),
  };
}
