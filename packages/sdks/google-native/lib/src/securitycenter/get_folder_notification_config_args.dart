// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_v1_get_folder_notification_config_args_doc}
/// Arguments for getFolderNotificationConfig.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_v1_get_folder_notification_config_args_doc}
class const GetFolderNotificationConfigArgs({
  required final pulumi.Input<String> folderId,
  required final pulumi.Input<String> notificationConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'folderId': folderId,
      'notificationConfigId': notificationConfigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      folderId: pulumi.decodeInput(map['folderId'], pulumi.decodeString),
      notificationConfigId: pulumi.decodeInput(
        map['notificationConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
