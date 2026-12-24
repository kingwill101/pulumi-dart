// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines whether to send email notifications from Microsoft Defender for Cloud to persons with specific RBAC roles on the subscription.
class const SecurityContactPropertiesNotificationsByRole({
  /// Defines which RBAC roles will get email notifications from Microsoft Defender for Cloud. List of allowed RBAC roles:
  final pulumi.Input<List<dynamic>?>? roles,

  /// Defines whether to send email notifications from AMicrosoft Defender for Cloud to persons with specific RBAC roles on the subscription.
  final pulumi.Input<dynamic>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'roles': ?roles, 'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
    );
  }
}
