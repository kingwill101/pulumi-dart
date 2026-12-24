// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigSignInEmail({
  /// Whether email auth is enabled for the project or not.
  required final pulumi.Input<bool> enabled,

  /// Whether a password is required for email auth or not. If true, both an email and
  /// password must be provided to sign in. If false, a user may sign in via either
  /// email/password or email link.
  final pulumi.Input<bool?>? passwordRequired,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'passwordRequired': ?passwordRequired,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      passwordRequired: pulumi.decodeOptionalInput(
        map['passwordRequired'],
        pulumi.decodeBool,
      ),
    );
  }
}
