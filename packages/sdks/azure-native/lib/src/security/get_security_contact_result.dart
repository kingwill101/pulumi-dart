// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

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
