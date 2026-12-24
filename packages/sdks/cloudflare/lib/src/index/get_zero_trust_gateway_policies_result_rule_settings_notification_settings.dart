// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewayPoliciesResultRuleSettingsNotificationSettings({
  /// Enable notification.
  required final pulumi.Input<bool> enabled,

  /// Indicates whether to pass the context information as query parameters.
  required final pulumi.Input<bool> includeContext,

  /// Customize the message shown in the notification.
  required final pulumi.Input<String> msg,

  /// Defines an optional URL to direct users to additional information. If unset, the notification opens a block page.
  required final pulumi.Input<String> supportUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'includeContext': includeContext,
      'msg': msg,
      'supportUrl': supportUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      includeContext: pulumi.decodeInput(
        map['includeContext'],
        pulumi.decodeBool,
      ),
      msg: pulumi.decodeInput(map['msg'], pulumi.decodeString),
      supportUrl: pulumi.decodeInput(map['supportUrl'], pulumi.decodeString),
    );
  }
}
