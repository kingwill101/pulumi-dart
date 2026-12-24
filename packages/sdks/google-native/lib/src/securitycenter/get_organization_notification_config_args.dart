// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_v1_get_organization_notification_config_args_doc}
/// Arguments for getOrganizationNotificationConfig.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_v1_get_organization_notification_config_args_doc}
class const GetOrganizationNotificationConfigArgs({
  required final pulumi.Input<String> notificationConfigId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notificationConfigId': notificationConfigId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notificationConfigId: pulumi.decodeInput(
        map['notificationConfigId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
