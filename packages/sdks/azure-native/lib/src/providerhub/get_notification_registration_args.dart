// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providerhub_get_notification_registration_args_doc}
/// Arguments for getNotificationRegistration.
/// {@endtemplate}
/// {@macro pulumi_providerhub_get_notification_registration_args_doc}
class const GetNotificationRegistrationArgs({
  /// The notification registration.
  required final pulumi.Input<String> notificationRegistrationName,

  /// The name of the resource provider hosted within ProviderHub.
  required final pulumi.Input<String> providerNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notificationRegistrationName': notificationRegistrationName,
      'providerNamespace': providerNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notificationRegistrationName: pulumi.decodeInput(
        map['notificationRegistrationName'],
        pulumi.decodeString,
      ),
      providerNamespace: pulumi.decodeInput(
        map['providerNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
