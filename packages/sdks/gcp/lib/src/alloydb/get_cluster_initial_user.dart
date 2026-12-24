// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterInitialUser({
  /// The initial password for the user.
  required final pulumi.Input<String> password,

  /// The initial password for the user.
  required final pulumi.Input<String> passwordWo,

  /// Triggers update of 'password_wo' write-only. Increment this value when an update to 'password_wo' is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  required final pulumi.Input<String> passwordWoVersion,

  /// The database username.
  required final pulumi.Input<String> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': password,
      'passwordWo': passwordWo,
      'passwordWoVersion': passwordWoVersion,
      'user': user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      passwordWo: pulumi.decodeInput(map['passwordWo'], pulumi.decodeString),
      passwordWoVersion: pulumi.decodeInput(
        map['passwordWoVersion'],
        pulumi.decodeString,
      ),
      user: pulumi.decodeInput(map['user'], pulumi.decodeString),
    );
  }
}
