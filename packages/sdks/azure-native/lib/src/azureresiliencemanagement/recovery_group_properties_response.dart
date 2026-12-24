import 'package:pulumi/pulumi.dart' as pulumi;

import 'recovery_group_custom_runbook_action_response.dart';
import 'recovery_group_manual_action_response.dart';

/// Properties of the recovery orchestration group.
class const RecoveryGroupPropertiesResponse({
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
  pulumi.Output<List<RecoveryGroupPropertiesResponsePostActionsUnion>?>?
  get postActionsValue => postActions
      ?.toOutput()
      .apply<List<RecoveryGroupPropertiesResponsePostActionsUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              List<RecoveryGroupPropertiesResponsePostActionsUnion>
            >(
              value,
              (items) => pulumi
                  .decodeList<RecoveryGroupPropertiesResponsePostActionsUnion>(
                    items,
                    RecoveryGroupPropertiesResponsePostActionsUnion.fromValue,
                  ),
            ),
      );

  /// Typed view of [preActions].
  pulumi.Output<List<RecoveryGroupPropertiesResponsePreActionsUnion>?>?
  get preActionsValue => preActions
      ?.toOutput()
      .apply<List<RecoveryGroupPropertiesResponsePreActionsUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              List<RecoveryGroupPropertiesResponsePreActionsUnion>
            >(
              value,
              (items) => pulumi
                  .decodeList<RecoveryGroupPropertiesResponsePreActionsUnion>(
                    items,
                    RecoveryGroupPropertiesResponsePreActionsUnion.fromValue,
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
sealed class RecoveryGroupPropertiesResponsePostActionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RecoveryGroupPropertiesResponsePostActionsUnion item => item,
    RecoveryGroupCustomRunbookActionResponse item =>
      RecoveryGroupPropertiesResponsePostActionsUnionAsRecoveryGroupCustomRunbookActionResponse(
        item,
      ),
    RecoveryGroupManualActionResponse item =>
      RecoveryGroupPropertiesResponsePostActionsUnionAsRecoveryGroupManualActionResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      RecoveryGroupPropertiesResponsePostActionsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RecoveryGroupPropertiesResponsePostActionsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'CustomRunbook' =>
      RecoveryGroupPropertiesResponsePostActionsUnionAsRecoveryGroupCustomRunbookActionResponse(
        RecoveryGroupCustomRunbookActionResponse.fromMap(map),
      ),
    'ManualAction' =>
      RecoveryGroupPropertiesResponsePostActionsUnionAsRecoveryGroupManualActionResponse(
        RecoveryGroupManualActionResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RecoveryGroupPropertiesResponsePostActionsUnion discriminator',
    ),
  };
}

final class const RecoveryGroupPropertiesResponsePostActionsUnionAsRecoveryGroupCustomRunbookActionResponse(
  final RecoveryGroupCustomRunbookActionResponse value,
) extends RecoveryGroupPropertiesResponsePostActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CustomRunbook', ...value.toMap()};
}

final class const RecoveryGroupPropertiesResponsePostActionsUnionAsRecoveryGroupManualActionResponse(
  final RecoveryGroupManualActionResponse value,
) extends RecoveryGroupPropertiesResponsePostActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ManualAction', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class RecoveryGroupPropertiesResponsePreActionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RecoveryGroupPropertiesResponsePreActionsUnion item => item,
    RecoveryGroupCustomRunbookActionResponse item =>
      RecoveryGroupPropertiesResponsePreActionsUnionAsRecoveryGroupCustomRunbookActionResponse(
        item,
      ),
    RecoveryGroupManualActionResponse item =>
      RecoveryGroupPropertiesResponsePreActionsUnionAsRecoveryGroupManualActionResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      RecoveryGroupPropertiesResponsePreActionsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RecoveryGroupPropertiesResponsePreActionsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'CustomRunbook' =>
      RecoveryGroupPropertiesResponsePreActionsUnionAsRecoveryGroupCustomRunbookActionResponse(
        RecoveryGroupCustomRunbookActionResponse.fromMap(map),
      ),
    'ManualAction' =>
      RecoveryGroupPropertiesResponsePreActionsUnionAsRecoveryGroupManualActionResponse(
        RecoveryGroupManualActionResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RecoveryGroupPropertiesResponsePreActionsUnion discriminator',
    ),
  };
}

final class const RecoveryGroupPropertiesResponsePreActionsUnionAsRecoveryGroupCustomRunbookActionResponse(
  final RecoveryGroupCustomRunbookActionResponse value,
) extends RecoveryGroupPropertiesResponsePreActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'CustomRunbook', ...value.toMap()};
}

final class const RecoveryGroupPropertiesResponsePreActionsUnionAsRecoveryGroupManualActionResponse(
  final RecoveryGroupManualActionResponse value,
) extends RecoveryGroupPropertiesResponsePreActionsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ManualAction', ...value.toMap()};
}
