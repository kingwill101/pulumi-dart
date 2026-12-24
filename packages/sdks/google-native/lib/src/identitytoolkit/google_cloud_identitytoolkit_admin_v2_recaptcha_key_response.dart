// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The reCAPTCHA key config. reCAPTCHA Enterprise offers different keys for different client platforms.
class const GoogleCloudIdentitytoolkitAdminV2RecaptchaKeyResponse({
  /// The reCAPTCHA Enterprise key resource name, e.g. "projects/{project}/keys/{key}"
  required final pulumi.Input<String> key,

  /// The client's platform type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
