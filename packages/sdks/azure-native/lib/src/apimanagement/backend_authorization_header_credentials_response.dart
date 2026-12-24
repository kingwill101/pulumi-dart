// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Authorization header information.
class const BackendAuthorizationHeaderCredentialsResponse({
  /// Authentication Parameter value.
  required final pulumi.Input<String> parameter,

  /// Authentication Scheme name.
  required final pulumi.Input<String> scheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parameter': parameter, 'scheme': scheme};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameter: pulumi.decodeInput(map['parameter'], pulumi.decodeString),
      scheme: pulumi.decodeInput(map['scheme'], pulumi.decodeString),
    );
  }
}
