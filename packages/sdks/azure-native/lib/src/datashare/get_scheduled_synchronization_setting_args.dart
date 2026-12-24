// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_get_scheduled_synchronization_setting_args_doc}
/// Arguments for getScheduledSynchronizationSetting.
/// {@endtemplate}
/// {@macro pulumi_datashare_get_scheduled_synchronization_setting_args_doc}
class const GetScheduledSynchronizationSettingArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the share.
  required final pulumi.Input<String> shareName,

  /// The name of the synchronizationSetting.
  required final pulumi.Input<String> synchronizationSettingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'resourceGroupName': resourceGroupName,
      'shareName': shareName,
      'synchronizationSettingName': synchronizationSettingName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
      synchronizationSettingName: pulumi.decodeInput(
        map['synchronizationSettingName'],
        pulumi.decodeString,
      ),
    );
  }
}
