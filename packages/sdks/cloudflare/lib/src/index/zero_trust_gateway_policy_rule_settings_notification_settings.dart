// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustGatewayPolicyRuleSettingsNotificationSettings({
  /// Enable notification.
  final pulumi.Input<bool?>? enabled,

  /// Indicates whether to pass the context information as query parameters.
  final pulumi.Input<bool?>? includeContext,

  /// Customize the message shown in the notification.
  final pulumi.Input<String?>? msg,

  /// Defines an optional URL to direct users to additional information. If unset, the notification opens a block page.
  final pulumi.Input<String?>? supportUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'includeContext': ?includeContext,
      'msg': ?msg,
      'supportUrl': ?supportUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      includeContext: pulumi.decodeOptionalInput(
        map['includeContext'],
        pulumi.decodeBool,
      ),
      msg: pulumi.decodeOptionalInput(map['msg'], pulumi.decodeString),
      supportUrl: pulumi.decodeOptionalInput(
        map['supportUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
