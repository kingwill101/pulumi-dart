import 'package:pulumi/pulumi.dart' as pulumi;

import 'recovery_group_custom_runbook_action.dart';
import 'recovery_group_manual_action.dart';

/// Properties of the recovery orchestration group.
class const RecoveryGroupProperties({
  /// A description of the recovery orchestration group.
  required final pulumi.Input<String> description,

  /// A unique id for the recovery orchestration group, which is a GUID.
  required final pulumi.Input<String> groupUniqueId,

  /// The order ID of the recovery orchestration group.
  required final pulumi.Input<int> orderId,

  /// Post-actions for the recovery orchestration group.
  final pulumi.Input<List<dynamic>?>? postActions,

  /// Pre-actions for the recovery orchestration group.
  final pulumi.Input<List<dynamic>?>? preActions,
}) {
  /// Typed view of [postActions].
  pulumi.Output<List<RecoveryGroupPropertiesPostActionsUnion>?>?
  get postActionsValue => postActions
      ?.toOutput()
      .apply<List<RecoveryGroupPropertiesPostActionsUnion>?>(
        (value) => pulumi
            .decodeOptional<List<RecoveryGroupPropertiesPostActionsUnion>>(
              value,
              (items) =>
                  pulumi.decodeList<RecoveryGroupPropertiesPostActionsUnion>(
                    items,
                    RecoveryGroupPropertiesPostActionsUnion.fromValue,
                  ),
            ),
      );

  /// Typed view of [preActions].
  pulumi.Output<List<RecoveryGroupPropertiesPreActionsUnion>?>?
  get preActionsValue => preActions
      ?.toOutput()
      .apply<List<RecoveryGroupPropertiesPreActionsUnion>?>(
        (value) =>
            pulumi.decodeOptional<List<RecoveryGroupPropertiesPreActionsUnion>>(
              value,
              (items) =>
                  pulumi.decodeList<RecoveryGroupPropertiesPreActionsUnion>(
                    items,
                    RecoveryGroupPropertiesPreActionsUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'groupUniqueId': groupUniqueId,
      'orderId': orderId,
      'postActions': ?postActions,
      'preActions': ?preActions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      groupUniqueId: pulumi.decodeInput(
        map['groupUniqueId'],
        pulumi.decodeString,
      ),
      orderId: pulumi.decodeInput(map['orderId'], pulumi.decodeInt),
      postActions: pulumi.decodeOptionalInput(
        map['postActions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      preActions: pulumi.decodeOptionalInput(
        map['preActions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class RecoveryGroupPropertiesPostActionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RecoveryGroupPropertiesPostActionsUnion item => item,
    RecoveryGroupCustomRunbookAction item =>
      RecoveryGroupPropertiesPostActionsUnionAsRecoveryGroupCustomRunbookAction(
        item,
      ),
    RecoveryGroupManualAction item =>
      RecoveryGroupPropertiesPostActionsUnionAsRecoveryGroupManualAction(item),
    Map map => pulumi.decodeObject(
      map,
      RecoveryGroupPropertiesPostActionsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RecoveryGroupPropertiesPostActionsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'CustomRunbook' =>
      RecoveryGroupPropertiesPostActionsUnionAsRecoveryGroupCustomRunbookAction(
        RecoveryGroupCustomRunbookAction.fromMap(map),
      ),
    'ManualAction' =>
      RecoveryGroupPropertiesPostActionsUnionAsRecoveryGroupManualAction(
        RecoveryGroupManualAction.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RecoveryGroupPropertiesPostActionsUnion discriminator',
    ),
  };
}

final class const RecoveryGroupPropertiesPostActionsUnionAsRecoveryGroupCustomRunbookAction(
  final RecoveryGroupCustomRunbookAction value,
) extends RecoveryGroupPropertiesPostActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CustomRunbook', ...value.toMap()};
}

final class const RecoveryGroupPropertiesPostActionsUnionAsRecoveryGroupManualAction(
  final RecoveryGroupManualAction value,
) extends RecoveryGroupPropertiesPostActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ManualAction', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class RecoveryGroupPropertiesPreActionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RecoveryGroupPropertiesPreActionsUnion item => item,
    RecoveryGroupCustomRunbookAction item =>
      RecoveryGroupPropertiesPreActionsUnionAsRecoveryGroupCustomRunbookAction(
        item,
      ),
    RecoveryGroupManualAction item =>
      RecoveryGroupPropertiesPreActionsUnionAsRecoveryGroupManualAction(item),
    Map map => pulumi.decodeObject(
      map,
      RecoveryGroupPropertiesPreActionsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RecoveryGroupPropertiesPreActionsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'CustomRunbook' =>
      RecoveryGroupPropertiesPreActionsUnionAsRecoveryGroupCustomRunbookAction(
        RecoveryGroupCustomRunbookAction.fromMap(map),
      ),
    'ManualAction' =>
      RecoveryGroupPropertiesPreActionsUnionAsRecoveryGroupManualAction(
        RecoveryGroupManualAction.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RecoveryGroupPropertiesPreActionsUnion discriminator',
    ),
  };
}

final class const RecoveryGroupPropertiesPreActionsUnionAsRecoveryGroupCustomRunbookAction(
  final RecoveryGroupCustomRunbookAction value,
) extends RecoveryGroupPropertiesPreActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CustomRunbook', ...value.toMap()};
}

final class const RecoveryGroupPropertiesPreActionsUnionAsRecoveryGroupManualAction(
  final RecoveryGroupManualAction value,
) extends RecoveryGroupPropertiesPreActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ManualAction', ...value.toMap()};
}
