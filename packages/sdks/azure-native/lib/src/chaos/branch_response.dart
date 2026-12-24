import 'package:pulumi/pulumi.dart' as pulumi;

import 'continuous_action_response.dart';
import 'delay_action_response.dart';
import 'discrete_action_response.dart';

/// Model that represents a branch in the step. 9 total per experiment.
class const BranchResponse({
  /// List of actions.
  required final pulumi.Input<List<dynamic>> actions,

  /// String of the branch name.
  required final pulumi.Input<String> name,
}) {
  /// Typed view of [actions].
  pulumi.Output<List<BranchResponseActionsUnion>> get actionsValue =>
      actions.toOutput().apply<List<BranchResponseActionsUnion>>(
        (items) => pulumi.decodeList<BranchResponseActionsUnion>(
          items,
          BranchResponseActionsUnion.fromValue,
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
sealed class BranchResponseActionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    BranchResponseActionsUnion item => item,
    ContinuousActionResponse item =>
      BranchResponseActionsUnionAsContinuousActionResponse(item),
    DelayActionResponse item => BranchResponseActionsUnionAsDelayActionResponse(
      item,
    ),
    DiscreteActionResponse item =>
      BranchResponseActionsUnionAsDiscreteActionResponse(item),
    Map map => pulumi.decodeObject(map, BranchResponseActionsUnion.fromMap),
    _ => throw FormatException('Invalid BranchResponseActionsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'continuous' => BranchResponseActionsUnionAsContinuousActionResponse(
      ContinuousActionResponse.fromMap(map),
    ),
    'delay' => BranchResponseActionsUnionAsDelayActionResponse(
      DelayActionResponse.fromMap(map),
    ),
    'discrete' => BranchResponseActionsUnionAsDiscreteActionResponse(
      DiscreteActionResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown BranchResponseActionsUnion discriminator',
    ),
  };
}

final class const BranchResponseActionsUnionAsContinuousActionResponse(
  final ContinuousActionResponse value,
) extends BranchResponseActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'continuous', ...value.toMap()};
}

final class const BranchResponseActionsUnionAsDelayActionResponse(
  final DelayActionResponse value,
) extends BranchResponseActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'delay', ...value.toMap()};
}

final class const BranchResponseActionsUnionAsDiscreteActionResponse(
  final DiscreteActionResponse value,
) extends BranchResponseActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'discrete', ...value.toMap()};
}
