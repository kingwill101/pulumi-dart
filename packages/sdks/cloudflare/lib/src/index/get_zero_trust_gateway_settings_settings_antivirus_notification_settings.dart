// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewaySettingsSettingsAntivirusNotificationSettings({
  /// Specify whether to enable notifications.
  required final pulumi.Input<bool> enabled,

  /// Specify whether to include context information as query parameters.
  required final pulumi.Input<bool> includeContext,

  /// Specify the message to show in the notification.
  required final pulumi.Input<String> msg,

  /// Specify a URL that directs users to more information. If unset, the notification opens a block page.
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
