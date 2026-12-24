import 'package:pulumi/pulumi.dart' as pulumi;

import 'notifications_source_alert.dart';
import 'notifications_source_attack_path.dart';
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
  /// Typed view of [notificationsSources].
  pulumi.Output<List<SecurityContactArgsNotificationsSourcesUnion>?>?
  get notificationsSourcesValue => notificationsSources
      ?.toOutput()
      .apply<List<SecurityContactArgsNotificationsSourcesUnion>?>(
        (value) => pulumi
            .decodeOptional<List<SecurityContactArgsNotificationsSourcesUnion>>(
              value,
              (items) => pulumi
                  .decodeList<SecurityContactArgsNotificationsSourcesUnion>(
                    items,
                    SecurityContactArgsNotificationsSourcesUnion.fromValue,
                  ),
            ),
      );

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

/// Typed variants selected by the 'sourceType' wire property.
sealed class SecurityContactArgsNotificationsSourcesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SecurityContactArgsNotificationsSourcesUnion item => item,
    NotificationsSourceAlert item =>
      SecurityContactArgsNotificationsSourcesUnionAsNotificationsSourceAlert(
        item,
      ),
    NotificationsSourceAttackPath item =>
      SecurityContactArgsNotificationsSourcesUnionAsNotificationsSourceAttackPath(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SecurityContactArgsNotificationsSourcesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SecurityContactArgsNotificationsSourcesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['sourceType']) {
    'Alert' =>
      SecurityContactArgsNotificationsSourcesUnionAsNotificationsSourceAlert(
        NotificationsSourceAlert.fromMap(map),
      ),
    'AttackPath' =>
      SecurityContactArgsNotificationsSourcesUnionAsNotificationsSourceAttackPath(
        NotificationsSourceAttackPath.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SecurityContactArgsNotificationsSourcesUnion discriminator',
    ),
  };
}

final class const SecurityContactArgsNotificationsSourcesUnionAsNotificationsSourceAlert(
  final NotificationsSourceAlert value,
) extends SecurityContactArgsNotificationsSourcesUnion {
  @override
  Map<String, dynamic> toMap() => {'sourceType': 'Alert', ...value.toMap()};
}

final class const SecurityContactArgsNotificationsSourcesUnionAsNotificationsSourceAttackPath(
  final NotificationsSourceAttackPath value,
) extends SecurityContactArgsNotificationsSourcesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'sourceType': 'AttackPath',
    ...value.toMap(),
  };
}
