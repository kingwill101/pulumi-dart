// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The credentials to authenticate a user agent with a server that is put in HTTP Authorization request header.
class const GoogleCloudIntegrationsV1alphaAuthTokenResponse({
  /// The token for the auth type.
  required final pulumi.Input<String> token,

  /// Authentication type, e.g. "Basic", "Bearer", etc.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'token': token, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      token: pulumi.decodeInput(map['token'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
