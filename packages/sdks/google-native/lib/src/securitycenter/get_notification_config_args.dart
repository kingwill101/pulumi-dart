// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_v1_get_notification_config_args_doc}
/// Arguments for getNotificationConfig.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_v1_get_notification_config_args_doc}
class const GetNotificationConfigArgs({
  required final pulumi.Input<String> notificationConfigId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notificationConfigId': notificationConfigId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notificationConfigId: pulumi.decodeInput(
        map['notificationConfigId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
