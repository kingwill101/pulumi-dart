// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_v1_get_notification_args_doc}
/// Arguments for getNotification.
/// {@endtemplate}
/// {@macro pulumi_storage_v1_get_notification_args_doc}
class const GetNotificationArgs({
  required final pulumi.Input<String> bucket,
  required final pulumi.Input<String> notification,
  final pulumi.Input<String?>? userProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'notification': notification,
      'userProject': ?userProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      notification: pulumi.decodeInput(
        map['notification'],
        pulumi.decodeString,
      ),
      userProject: pulumi.decodeOptionalInput(
        map['userProject'],
        pulumi.decodeString,
      ),
    );
  }
}
