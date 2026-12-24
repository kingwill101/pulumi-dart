import 'package:pulumi/pulumi.dart' as pulumi;

import 'adhoc_based_trigger_context_response.dart';
import 'azure_backup_params_response.dart';
import 'data_store_info_base_response.dart';
import 'schedule_based_trigger_context_response.dart';

/// Azure backup rule
class const AzureBackupRuleResponse({
  /// BackupParameters base
  final pulumi.Input<AzureBackupParamsResponse?>? backupParameters,

  /// DataStoreInfo base
  required final pulumi.Input<DataStoreInfoBaseResponse> dataStore,
  required final pulumi.Input<String> name,

  /// Expected value is 'AzureBackupRule'.
  required final pulumi.Input<String> objectType,

  /// Trigger context
  required final pulumi.Input<dynamic> trigger,
}) {
  /// Typed view of [trigger].
  pulumi.Output<AzureBackupRuleResponseTriggerUnion> get triggerValue =>
      pulumi.decodeUnionInput<AzureBackupRuleResponseTriggerUnion>(
        trigger,
        AzureBackupRuleResponseTriggerUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupParameters':
          ?pulumi.Input.mapOptionalInputValue<
            AzureBackupParamsResponse,
            Map<String, dynamic>
          >(backupParameters, (value) => value.toMap()),
      'dataStore':
          pulumi.Input.mapInputValue<
            DataStoreInfoBaseResponse,
            Map<String, dynamic>
          >(dataStore, (value) => value.toMap()),
      'name': name,
      'objectType': objectType,
      'trigger': trigger,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupParameters: pulumi.decodeOptionalObjectInput(
        map['backupParameters'],
        AzureBackupParamsResponse.fromMap,
      ),
      dataStore: pulumi.decodeObjectInput(
        map['dataStore'],
        DataStoreInfoBaseResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      trigger: pulumi.decodeInput(map['trigger'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'objectType' wire property.
sealed class AzureBackupRuleResponseTriggerUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureBackupRuleResponseTriggerUnion item => item,
    AdhocBasedTriggerContextResponse item =>
      AzureBackupRuleResponseTriggerUnionAsAdhocBasedTriggerContextResponse(
        item,
      ),
    ScheduleBasedTriggerContextResponse item =>
      AzureBackupRuleResponseTriggerUnionAsScheduleBasedTriggerContextResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureBackupRuleResponseTriggerUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureBackupRuleResponseTriggerUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['objectType']) {
    'AdhocBasedTriggerContext' =>
      AzureBackupRuleResponseTriggerUnionAsAdhocBasedTriggerContextResponse(
        AdhocBasedTriggerContextResponse.fromMap(map),
      ),
    'ScheduleBasedTriggerContext' =>
      AzureBackupRuleResponseTriggerUnionAsScheduleBasedTriggerContextResponse(
        ScheduleBasedTriggerContextResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureBackupRuleResponseTriggerUnion discriminator',
    ),
  };
}

final class const AzureBackupRuleResponseTriggerUnionAsAdhocBasedTriggerContextResponse(
  final AdhocBasedTriggerContextResponse value,
) extends AzureBackupRuleResponseTriggerUnion {
  @override
  Map<String, dynamic> toMap() => {
    'objectType': 'AdhocBasedTriggerContext',
    ...value.toMap(),
  };
}

final class const AzureBackupRuleResponseTriggerUnionAsScheduleBasedTriggerContextResponse(
  final ScheduleBasedTriggerContextResponse value,
) extends AzureBackupRuleResponseTriggerUnion {
  @override
  Map<String, dynamic> toMap() => {
    'objectType': 'ScheduleBasedTriggerContext',
    ...value.toMap(),
  };
}
