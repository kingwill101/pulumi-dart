// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A service account that acts as an identity.
class const ServiceAccount({
  /// Optional. Email address of the service account.
  final pulumi.Input<String?>? email,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': ?email};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
    );
  }
}
