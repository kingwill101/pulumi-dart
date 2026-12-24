// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notification_registration_properties.dart';

/// {@template pulumi_providerhub_notification_registration_args_doc}
/// The set of arguments for NotificationRegistration.
/// {@endtemplate}
/// {@macro pulumi_providerhub_notification_registration_args_doc}
class const NotificationRegistrationArgs({
  /// The notification registration.
  final pulumi.Input<String?>? notificationRegistrationName,
  final pulumi.Input<NotificationRegistrationProperties?>? properties,

  /// The name of the resource provider hosted within ProviderHub.
  required final pulumi.Input<String> providerNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notificationRegistrationName': ?notificationRegistrationName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationRegistrationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'providerNamespace': providerNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notificationRegistrationName: pulumi.decodeOptionalInput(
        map['notificationRegistrationName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        NotificationRegistrationProperties.fromMap,
      ),
      providerNamespace: pulumi.decodeInput(
        map['providerNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
