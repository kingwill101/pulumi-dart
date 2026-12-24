import 'package:pulumi/pulumi.dart' as pulumi;

import 'adhoc_based_trigger_context.dart';
import 'azure_backup_params.dart';
import 'data_store_info_base.dart';
import 'schedule_based_trigger_context.dart';

/// Azure backup rule
class const AzureBackupRule({
  /// BackupParameters base
  final pulumi.Input<AzureBackupParams?>? backupParameters,

  /// DataStoreInfo base
  required final pulumi.Input<DataStoreInfoBase> dataStore,
  required final pulumi.Input<String> name,

  /// Expected value is 'AzureBackupRule'.
  required final pulumi.Input<String> objectType,

  /// Trigger context
  required final pulumi.Input<dynamic> trigger,
}) {
  /// Typed view of [trigger].
  pulumi.Output<AzureBackupRuleTriggerUnion> get triggerValue =>
      pulumi.decodeUnionInput<AzureBackupRuleTriggerUnion>(
        trigger,
        AzureBackupRuleTriggerUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupParameters':
          ?pulumi.Input.mapOptionalInputValue<
            AzureBackupParams,
            Map<String, dynamic>
          >(backupParameters, (value) => value.toMap()),
      'dataStore':
          pulumi.Input.mapInputValue<DataStoreInfoBase, Map<String, dynamic>>(
            dataStore,
            (value) => value.toMap(),
          ),
      'name': name,
      'objectType': objectType,
      'trigger': trigger,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupParameters: pulumi.decodeOptionalObjectInput(
        map['backupParameters'],
        AzureBackupParams.fromMap,
      ),
      dataStore: pulumi.decodeObjectInput(
        map['dataStore'],
        DataStoreInfoBase.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      trigger: pulumi.decodeInput(map['trigger'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'objectType' wire property.
sealed class AzureBackupRuleTriggerUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureBackupRuleTriggerUnion item => item,
    AdhocBasedTriggerContext item =>
      AzureBackupRuleTriggerUnionAsAdhocBasedTriggerContext(item),
    ScheduleBasedTriggerContext item =>
      AzureBackupRuleTriggerUnionAsScheduleBasedTriggerContext(item),
    Map map => pulumi.decodeObject(map, AzureBackupRuleTriggerUnion.fromMap),
    _ => throw FormatException('Invalid AzureBackupRuleTriggerUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['objectType']) {
    'AdhocBasedTriggerContext' =>
      AzureBackupRuleTriggerUnionAsAdhocBasedTriggerContext(
        AdhocBasedTriggerContext.fromMap(map),
      ),
    'ScheduleBasedTriggerContext' =>
      AzureBackupRuleTriggerUnionAsScheduleBasedTriggerContext(
        ScheduleBasedTriggerContext.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureBackupRuleTriggerUnion discriminator',
    ),
  };
}

final class const AzureBackupRuleTriggerUnionAsAdhocBasedTriggerContext(
  final AdhocBasedTriggerContext value,
) extends AzureBackupRuleTriggerUnion {
  @override
  Map<String, dynamic> toMap() => {
    'objectType': 'AdhocBasedTriggerContext',
    ...value.toMap(),
  };
}

final class const AzureBackupRuleTriggerUnionAsScheduleBasedTriggerContext(
  final ScheduleBasedTriggerContext value,
) extends AzureBackupRuleTriggerUnion {
  @override
  Map<String, dynamic> toMap() => {
    'objectType': 'ScheduleBasedTriggerContext',
    ...value.toMap(),
  };
}
