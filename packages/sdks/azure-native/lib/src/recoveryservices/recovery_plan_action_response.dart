import 'package:pulumi/pulumi.dart' as pulumi;

import 'recovery_plan_automation_runbook_action_details_response.dart';
import 'recovery_plan_manual_action_details_response.dart';
import 'recovery_plan_script_action_details_response.dart';

/// Recovery plan action details.
class const RecoveryPlanActionResponse({
  /// The action name.
  required final pulumi.Input<String> actionName,

  /// The custom details.
  required final pulumi.Input<dynamic> customDetails,

  /// The list of failover directions.
  required final pulumi.Input<List<String>> failoverDirections,

  /// The list of failover types.
  required final pulumi.Input<List<String>> failoverTypes,
}) {
  /// Typed view of [customDetails].
  pulumi.Output<RecoveryPlanActionResponseCustomDetailsUnion>
  get customDetailsValue =>
      pulumi.decodeUnionInput<RecoveryPlanActionResponseCustomDetailsUnion>(
        customDetails,
        RecoveryPlanActionResponseCustomDetailsUnion.fromValue,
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
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      failoverTypes: pulumi.decodeInput(
        map['failoverTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class RecoveryPlanActionResponseCustomDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RecoveryPlanActionResponseCustomDetailsUnion item => item,
    RecoveryPlanAutomationRunbookActionDetailsResponse item =>
      RecoveryPlanActionResponseCustomDetailsUnionAsRecoveryPlanAutomationRunbookActionDetailsResponse(
        item,
      ),
    RecoveryPlanManualActionDetailsResponse item =>
      RecoveryPlanActionResponseCustomDetailsUnionAsRecoveryPlanManualActionDetailsResponse(
        item,
      ),
    RecoveryPlanScriptActionDetailsResponse item =>
      RecoveryPlanActionResponseCustomDetailsUnionAsRecoveryPlanScriptActionDetailsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      RecoveryPlanActionResponseCustomDetailsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RecoveryPlanActionResponseCustomDetailsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'AutomationRunbookActionDetails' =>
      RecoveryPlanActionResponseCustomDetailsUnionAsRecoveryPlanAutomationRunbookActionDetailsResponse(
        RecoveryPlanAutomationRunbookActionDetailsResponse.fromMap(map),
      ),
    'ManualActionDetails' =>
      RecoveryPlanActionResponseCustomDetailsUnionAsRecoveryPlanManualActionDetailsResponse(
        RecoveryPlanManualActionDetailsResponse.fromMap(map),
      ),
    'ScriptActionDetails' =>
      RecoveryPlanActionResponseCustomDetailsUnionAsRecoveryPlanScriptActionDetailsResponse(
        RecoveryPlanScriptActionDetailsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RecoveryPlanActionResponseCustomDetailsUnion discriminator',
    ),
  };
}

final class const RecoveryPlanActionResponseCustomDetailsUnionAsRecoveryPlanAutomationRunbookActionDetailsResponse(
  final RecoveryPlanAutomationRunbookActionDetailsResponse value,
) extends RecoveryPlanActionResponseCustomDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'AutomationRunbookActionDetails',
    ...value.toMap(),
  };
}

final class const RecoveryPlanActionResponseCustomDetailsUnionAsRecoveryPlanManualActionDetailsResponse(
  final RecoveryPlanManualActionDetailsResponse value,
) extends RecoveryPlanActionResponseCustomDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'ManualActionDetails',
    ...value.toMap(),
  };
}

final class const RecoveryPlanActionResponseCustomDetailsUnionAsRecoveryPlanScriptActionDetailsResponse(
  final RecoveryPlanScriptActionDetailsResponse value,
) extends RecoveryPlanActionResponseCustomDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'ScriptActionDetails',
    ...value.toMap(),
  };
}
