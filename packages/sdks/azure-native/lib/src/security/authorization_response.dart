// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Authorization payload.
class const AuthorizationResponse({
  /// Gets or sets one-time OAuth code to exchange for refresh and access tokens.
  ///
  /// Only used during PUT/PATCH operations. The secret is cleared during GET.
  final pulumi.Input<String?>? code,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': ?code};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
    );
  }
}
