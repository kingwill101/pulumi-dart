// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of a NotificationHub XiaomiCredential.
class const XiaomiCredentialResponse({
  /// Gets or sets app secret.
  final pulumi.Input<String?>? appSecret,

  /// Gets or sets xiaomi service endpoint.
  final pulumi.Input<String?>? endpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'appSecret': ?appSecret, 'endpoint': ?endpoint};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appSecret: pulumi.decodeOptionalInput(
        map['appSecret'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
