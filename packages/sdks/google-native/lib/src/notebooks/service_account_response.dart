// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A service account that acts as an identity.
class const ServiceAccountResponse({
  /// Optional. Email address of the service account.
  required final pulumi.Input<String> email,

  /// The list of scopes to be made available for this service account. Set by the CLH to https://www.googleapis.com/auth/cloud-platform
  required final pulumi.Input<List<String>> scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': email, 'scopes': scopes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
