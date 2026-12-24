import 'package:pulumi/pulumi.dart' as pulumi;

import 'recovery_plan_automation_runbook_action_details.dart';
import 'recovery_plan_manual_action_details.dart';
import 'recovery_plan_script_action_details.dart';

/// Recovery plan action details.
class const RecoveryPlanAction({
  /// The action name.
  required final pulumi.Input<String> actionName,

  /// The custom details.
  required final pulumi.Input<dynamic> customDetails,

  /// The list of failover directions.
  required final pulumi.Input<List<dynamic>> failoverDirections,

  /// The list of failover types.
  required final pulumi.Input<List<dynamic>> failoverTypes,
}) {
  /// Typed view of [customDetails].
  pulumi.Output<RecoveryPlanActionCustomDetailsUnion> get customDetailsValue =>
      pulumi.decodeUnionInput<RecoveryPlanActionCustomDetailsUnion>(
        customDetails,
        RecoveryPlanActionCustomDetailsUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionName': actionName,
      'customDetails': customDetails,
      'failoverDirections': failoverDirections,
      'failoverTypes': failoverTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionName: pulumi.decodeInput(map['actionName'], pulumi.decodeString),
      customDetails: pulumi.decodeInput(map['customDetails'], (value) => value),
      failoverDirections: pulumi.decodeInput(
        map['failoverDirections'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      failoverTypes: pulumi.decodeInput(
        map['failoverTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class RecoveryPlanActionCustomDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RecoveryPlanActionCustomDetailsUnion item => item,
    RecoveryPlanAutomationRunbookActionDetails item =>
      RecoveryPlanActionCustomDetailsUnionAsRecoveryPlanAutomationRunbookActionDetails(
        item,
      ),
    RecoveryPlanManualActionDetails item =>
      RecoveryPlanActionCustomDetailsUnionAsRecoveryPlanManualActionDetails(
        item,
      ),
    RecoveryPlanScriptActionDetails item =>
      RecoveryPlanActionCustomDetailsUnionAsRecoveryPlanScriptActionDetails(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      RecoveryPlanActionCustomDetailsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RecoveryPlanActionCustomDetailsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'AutomationRunbookActionDetails' =>
      RecoveryPlanActionCustomDetailsUnionAsRecoveryPlanAutomationRunbookActionDetails(
        RecoveryPlanAutomationRunbookActionDetails.fromMap(map),
      ),
    'ManualActionDetails' =>
      RecoveryPlanActionCustomDetailsUnionAsRecoveryPlanManualActionDetails(
        RecoveryPlanManualActionDetails.fromMap(map),
      ),
    'ScriptActionDetails' =>
      RecoveryPlanActionCustomDetailsUnionAsRecoveryPlanScriptActionDetails(
        RecoveryPlanScriptActionDetails.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RecoveryPlanActionCustomDetailsUnion discriminator',
    ),
  };
}

final class const RecoveryPlanActionCustomDetailsUnionAsRecoveryPlanAutomationRunbookActionDetails(
  final RecoveryPlanAutomationRunbookActionDetails value,
) extends RecoveryPlanActionCustomDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'AutomationRunbookActionDetails',
    ...value.toMap(),
  };
}

final class const RecoveryPlanActionCustomDetailsUnionAsRecoveryPlanManualActionDetails(
  final RecoveryPlanManualActionDetails value,
) extends RecoveryPlanActionCustomDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'ManualActionDetails',
    ...value.toMap(),
  };
}

final class const RecoveryPlanActionCustomDetailsUnionAsRecoveryPlanScriptActionDetails(
  final RecoveryPlanScriptActionDetails value,
) extends RecoveryPlanActionCustomDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'ScriptActionDetails',
    ...value.toMap(),
  };
}
