// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'settings_email_notification_settings.dart';
import 'settings_service_account_approver_settings.dart';

/// {@template pulumi_privilegedaccessmanager_settings_settings_args_doc}
/// The set of arguments for Settings.
/// {@endtemplate}
/// {@macro pulumi_privilegedaccessmanager_settings_settings_args_doc}
class const SettingsArgs({
  /// EmailNotificationSettings defines node-wide email notification preferences for various PAM events.
  /// Structure is documented below.
  final pulumi.Input<SettingsEmailNotificationSettings?>?
  emailNotificationSettings,

  /// The region of the PAM settings resource.
  required final pulumi.Input<String> location,

  /// Format: projects/{project-id|project-number} or organizations/{organization-number} or folders/{folder-number}
  required final pulumi.Input<String> parent,

  /// This controls the node-level settings for allowing service accounts as approvers.
  /// Structure is documented below.
  final pulumi.Input<SettingsServiceAccountApproverSettings?>?
  serviceAccountApproverSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailNotificationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsEmailNotificationSettings,
            Map<String, dynamic>
          >(emailNotificationSettings, (value) => value.toMap()),
      'location': location,
      'parent': parent,
      'serviceAccountApproverSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsServiceAccountApproverSettings,
            Map<String, dynamic>
          >(serviceAccountApproverSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailNotificationSettings: pulumi.decodeOptionalObjectInput(
        map['emailNotificationSettings'],
        SettingsEmailNotificationSettings.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      serviceAccountApproverSettings: pulumi.decodeOptionalObjectInput(
        map['serviceAccountApproverSettings'],
        SettingsServiceAccountApproverSettings.fromMap,
      ),
    );
  }
}
