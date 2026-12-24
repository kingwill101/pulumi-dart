// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_backup_params.dart';
import 'data_store_info_base.dart';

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
