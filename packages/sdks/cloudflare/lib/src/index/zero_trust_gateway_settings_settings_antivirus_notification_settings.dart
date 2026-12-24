// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustGatewaySettingsSettingsAntivirusNotificationSettings({
  /// Specify whether to enable notifications.
  final pulumi.Input<bool?>? enabled,

  /// Specify whether to include context information as query parameters.
  final pulumi.Input<bool?>? includeContext,

  /// Specify the message to show in the notification.
  final pulumi.Input<String?>? msg,

  /// Specify a URL that directs users to more information. If unset, the notification opens a block page.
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
