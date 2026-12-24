// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents an HTTP certificate challenge.
class const CertHttpChallengeResponse({
  /// The URL path on which to serve the specified token to satisfy the certificate challenge.
  required final pulumi.Input<String> path,

  /// The token to serve at the specified URL path to satisfy the certificate challenge.
  required final pulumi.Input<String> token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': path, 'token': token};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      token: pulumi.decodeInput(map['token'], pulumi.decodeString),
    );
  }
}
