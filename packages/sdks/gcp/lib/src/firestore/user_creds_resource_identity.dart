// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserCredsResourceIdentity({
  /// (Output)
  /// The principal identifier string.
  /// See https://cloud.google.com/iam/docs/principal-identifiers.
  final pulumi.Input<String?>? principal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'principal': ?principal};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principal: pulumi.decodeOptionalInput(
        map['principal'],
        pulumi.decodeString,
      ),
    );
  }
}
