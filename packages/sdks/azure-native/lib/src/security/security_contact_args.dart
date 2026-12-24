// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_contact_properties_notifications_by_role.dart';

/// {@template pulumi_security_security_contact_args_doc}
/// The set of arguments for SecurityContact.
/// {@endtemplate}
/// {@macro pulumi_security_security_contact_args_doc}
class const SecurityContactArgs({
  /// List of email addresses which will get notifications from Microsoft Defender for Cloud by the configurations defined in this security contact.
  final pulumi.Input<String?>? emails,

  /// Indicates whether the security contact is enabled.
  final pulumi.Input<bool?>? isEnabled,

  /// Defines whether to send email notifications from Microsoft Defender for Cloud to persons with specific RBAC roles on the subscription.
  final pulumi.Input<SecurityContactPropertiesNotificationsByRole?>?
  notificationsByRole,

  /// A collection of sources types which evaluate the email notification.
  final pulumi.Input<List<dynamic>?>? notificationsSources,

  /// The security contact's phone number
  final pulumi.Input<String?>? phone,

  /// Name of the security contact object
  final pulumi.Input<String?>? securityContactName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emails': ?emails,
      'isEnabled': ?isEnabled,
      'notificationsByRole':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityContactPropertiesNotificationsByRole,
            Map<String, dynamic>
          >(notificationsByRole, (value) => value.toMap()),
      'notificationsSources': ?notificationsSources,
      'phone': ?phone,
      'securityContactName': ?securityContactName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emails: pulumi.decodeOptionalInput(map['emails'], pulumi.decodeString),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      notificationsByRole: pulumi.decodeOptionalObjectInput(
        map['notificationsByRole'],
        SecurityContactPropertiesNotificationsByRole.fromMap,
      ),
      notificationsSources: pulumi.decodeOptionalInput(
        map['notificationsSources'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      phone: pulumi.decodeOptionalInput(map['phone'], pulumi.decodeString),
      securityContactName: pulumi.decodeOptionalInput(
        map['securityContactName'],
        pulumi.decodeString,
      ),
    );
  }
}
