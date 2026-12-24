import 'package:pulumi/pulumi.dart' as pulumi;

import 'notifications_source_alert_response.dart';
import 'notifications_source_attack_path_response.dart';
import 'security_contact_properties_notifications_by_role_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSecurityContact.
class const GetSecurityContactResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// List of email addresses which will get notifications from Microsoft Defender for Cloud by the configurations defined in this security contact.
  final String? emails,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Indicates whether the security contact is enabled.
  final bool? isEnabled,

  /// The name of the resource
  final String? name,

  /// Defines whether to send email notifications from Microsoft Defender for Cloud to persons with specific RBAC roles on the subscription.
  final SecurityContactPropertiesNotificationsByRoleResponse?
  notificationsByRole,

  /// A collection of sources types which evaluate the email notification.
  final List<dynamic>? notificationsSources,

  /// The security contact's phone number
  final String? phone,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [notificationsSources].
  List<GetSecurityContactResultNotificationsSourcesUnion>?
  get notificationsSourcesValue => pulumi
      .decodeOptional<List<GetSecurityContactResultNotificationsSourcesUnion>>(
        notificationsSources,
        (items) => pulumi
            .decodeList<GetSecurityContactResultNotificationsSourcesUnion>(
              items,
              GetSecurityContactResultNotificationsSourcesUnion.fromValue,
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'emails': ?emails,
      'id': ?id,
      'isEnabled': ?isEnabled,
      'name': ?name,
      'notificationsByRole': ?notificationsByRole?.toMap(),
      'notificationsSources': ?notificationsSources,
      'phone': ?phone,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      emails: pulumi.decodeOptional(map['emails'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isEnabled: pulumi.decodeOptional(map['isEnabled'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notificationsByRole: pulumi.decodeNullableObject(
        map['notificationsByRole'],
        SecurityContactPropertiesNotificationsByRoleResponse.fromMap,
      ),
      notificationsSources: pulumi.decodeOptional(
        map['notificationsSources'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      phone: pulumi.decodeOptional(map['phone'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'sourceType' wire property.
sealed class GetSecurityContactResultNotificationsSourcesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetSecurityContactResultNotificationsSourcesUnion item => item,
    NotificationsSourceAlertResponse item =>
      GetSecurityContactResultNotificationsSourcesUnionAsNotificationsSourceAlertResponse(
        item,
      ),
    NotificationsSourceAttackPathResponse item =>
      GetSecurityContactResultNotificationsSourcesUnionAsNotificationsSourceAttackPathResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetSecurityContactResultNotificationsSourcesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetSecurityContactResultNotificationsSourcesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['sourceType']) {
    'Alert' =>
      GetSecurityContactResultNotificationsSourcesUnionAsNotificationsSourceAlertResponse(
        NotificationsSourceAlertResponse.fromMap(map),
      ),
    'AttackPath' =>
      GetSecurityContactResultNotificationsSourcesUnionAsNotificationsSourceAttackPathResponse(
        NotificationsSourceAttackPathResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetSecurityContactResultNotificationsSourcesUnion discriminator',
    ),
  };
}

final class const GetSecurityContactResultNotificationsSourcesUnionAsNotificationsSourceAlertResponse(
  final NotificationsSourceAlertResponse value,
) extends GetSecurityContactResultNotificationsSourcesUnion {
  @override
  Map<String, dynamic> toMap() => {'sourceType': 'Alert', ...value.toMap()};
}

final class const GetSecurityContactResultNotificationsSourcesUnionAsNotificationsSourceAttackPathResponse(
  final NotificationsSourceAttackPathResponse value,
) extends GetSecurityContactResultNotificationsSourcesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'sourceType': 'AttackPath',
    ...value.toMap(),
  };
}
