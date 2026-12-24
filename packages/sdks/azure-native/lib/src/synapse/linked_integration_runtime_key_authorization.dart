// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secure_string.dart';

/// The key authorization type integration runtime.
class const LinkedIntegrationRuntimeKeyAuthorization({
  /// The authorization type for integration runtime sharing.
  /// Expected value is 'Key'.
  required final pulumi.Input<String> authorizationType,

  /// The key used for authorization.
  required final pulumi.Input<SecureString> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationType': authorizationType,
      'key': pulumi.Input.mapInputValue<SecureString, Map<String, dynamic>>(
        key,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationType: pulumi.decodeInput(
        map['authorizationType'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeObjectInput(map['key'], SecureString.fromMap),
    );
  }
}
