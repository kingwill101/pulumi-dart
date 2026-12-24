// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EdgeCacheKeysetValidationSharedKey({
  /// The name of the secret version in Secret Manager.
  /// The resource name of the secret version must be in the format `projects/*/secrets/*/versions/*` where the `*` values are replaced by the secrets themselves.
  /// The secrets must be at least 16 bytes large.  The recommended secret size depends on the signature algorithm you are using.
  /// * If you are using HMAC-SHA1, we suggest 20-byte secrets.
  /// * If you are using HMAC-SHA256, we suggest 32-byte secrets.
  /// See RFC 2104, Section 3 for more details on these recommendations.
  required final pulumi.Input<String> secretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secretVersion': secretVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretVersion: pulumi.decodeInput(
        map['secretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
