// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A set header action sets a header and forwards the request to the backend. This can be used to trigger custom protection implemented on the backend.
class const GoogleCloudRecaptchaenterpriseV1FirewallActionSetHeaderActionResponse({
  /// Optional. The header key to set in the request to the backend server.
  required final pulumi.Input<String> key,

  /// Optional. The header value to set in the request to the backend server.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
