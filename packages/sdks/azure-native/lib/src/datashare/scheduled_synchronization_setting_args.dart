// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_scheduled_synchronization_setting_args_doc}
/// The set of arguments for ScheduledSynchronizationSetting.
/// {@endtemplate}
/// {@macro pulumi_datashare_scheduled_synchronization_setting_args_doc}
class const ScheduledSynchronizationSettingArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// Kind of synchronization setting.
  /// Expected value is 'ScheduleBased'.
  required final pulumi.Input<String> kind,

  /// Recurrence Interval
  required final pulumi.Input<dynamic> recurrenceInterval,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the share to add the synchronization setting to.
  required final pulumi.Input<String> shareName,

  /// The name of the synchronizationSetting.
  final pulumi.Input<String?>? synchronizationSettingName,

  /// Synchronization time
  required final pulumi.Input<String> synchronizationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'kind': kind,
      'recurrenceInterval': recurrenceInterval,
      'resourceGroupName': resourceGroupName,
      'shareName': shareName,
      'synchronizationSettingName': ?synchronizationSettingName,
      'synchronizationTime': synchronizationTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      recurrenceInterval: pulumi.decodeInput(
        map['recurrenceInterval'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
      synchronizationSettingName: pulumi.decodeOptionalInput(
        map['synchronizationSettingName'],
        pulumi.decodeString,
      ),
      synchronizationTime: pulumi.decodeInput(
        map['synchronizationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
