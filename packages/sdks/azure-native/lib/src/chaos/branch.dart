import 'package:pulumi/pulumi.dart' as pulumi;

import 'continuous_action.dart';
import 'delay_action.dart';
import 'discrete_action.dart';

/// Model that represents a branch in the step. 9 total per experiment.
class const Branch({
  /// List of actions.
  required final pulumi.Input<List<dynamic>> actions,

  /// String of the branch name.
  required final pulumi.Input<String> name,
}) {
  /// Typed view of [actions].
  pulumi.Output<List<BranchActionsUnion>> get actionsValue =>
      actions.toOutput().apply<List<BranchActionsUnion>>(
        (items) => pulumi.decodeList<BranchActionsUnion>(
          items,
          BranchActionsUnion.fromValue,
        ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'actions': actions, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class BranchActionsUnion implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    BranchActionsUnion item => item,
    ContinuousAction item => BranchActionsUnionAsContinuousAction(item),
    DelayAction item => BranchActionsUnionAsDelayAction(item),
    DiscreteAction item => BranchActionsUnionAsDiscreteAction(item),
    Map map => pulumi.decodeObject(map, BranchActionsUnion.fromMap),
    _ => throw FormatException('Invalid BranchActionsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'continuous' => BranchActionsUnionAsContinuousAction(
      ContinuousAction.fromMap(map),
    ),
    'delay' => BranchActionsUnionAsDelayAction(DelayAction.fromMap(map)),
    'discrete' => BranchActionsUnionAsDiscreteAction(
      DiscreteAction.fromMap(map),
    ),
    _ => throw FormatException('Unknown BranchActionsUnion discriminator'),
  };
}

final class const BranchActionsUnionAsContinuousAction(
  final ContinuousAction value,
) extends BranchActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'continuous', ...value.toMap()};
}

final class const BranchActionsUnionAsDelayAction(final DelayAction value)
    extends BranchActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'delay', ...value.toMap()};
}

final class const BranchActionsUnionAsDiscreteAction(final DiscreteAction value)
    extends BranchActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'discrete', ...value.toMap()};
}
